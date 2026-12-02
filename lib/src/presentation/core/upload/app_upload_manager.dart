import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../domain/entities/asset_upload.dart';
import '../../../domain/entities/camera_recording.dart';
import '../../../domain/repositories/asset_upload_repository.dart';
import 'upload_before_unload.dart';

enum AppUploadJobStatus { queued, uploading, completed, failed }

class AppUploadJob {
  const AppUploadJob({
    required this.localId,
    required this.fileName,
    required this.uploadUrl,
    required this.uploadId,
    required this.traceId,
    required this.file,
    required this.status,
    this.progressPercent = 0,
    this.message = '',
  });

  final String localId;
  final String fileName;
  final String uploadUrl;
  final String uploadId;
  final String traceId;
  final CameraRecordingFile file;
  final AppUploadJobStatus status;
  final double progressPercent;
  final String message;

  AppUploadJob copyWith({
    AppUploadJobStatus? status,
    double? progressPercent,
    String? message,
  }) {
    return AppUploadJob(
      localId: localId,
      fileName: fileName,
      uploadUrl: uploadUrl,
      uploadId: uploadId,
      traceId: traceId,
      file: file,
      status: status ?? this.status,
      progressPercent: progressPercent ?? this.progressPercent,
      message: message ?? this.message,
    );
  }
}

/// 앱에 하나. 창은 POST /uploads 후 닫고, 조각은 여기서 보낸다.
class AppUploadManager extends ChangeNotifier {
  AppUploadManager(this._repository);

  static const int maxConcurrent = 3;

  final AssetUploadRepository _repository;

  final List<AppUploadJob> _jobs = [];
  int _idSeq = 0;
  int _activeWorkers = 0;
  bool _pumpScheduled = false;
  VoidCallback? _beforeUnloadRemover;

  List<AppUploadJob> get jobs => List.unmodifiable(_jobs);

  int get activeCount => _jobs
      .where(
        (job) =>
            job.status == AppUploadJobStatus.queued ||
            job.status == AppUploadJobStatus.uploading,
      )
      .length;

  int get totalCount => _jobs.length;

  int get completedCount => _jobs
      .where((job) => job.status == AppUploadJobStatus.completed)
      .length;

  bool get isTransferring => activeCount > 0;

  String get summaryLabel {
    if (totalCount == 0) {
      return '';
    }
    return '업로드 $completedCount/$totalCount';
  }

  void enqueueSession({
    required TusUploadSession session,
    required CameraRecordingFile file,
  }) {
    _idSeq += 1;
    _jobs.insert(
      0,
      AppUploadJob(
        localId: 'u$_idSeq',
        fileName: file.fileName,
        uploadUrl: session.uploadUrl,
        uploadId: session.uploadId,
        traceId: session.traceId,
        file: file,
        status: AppUploadJobStatus.queued,
      ),
    );
    _syncBeforeUnload();
    notifyListeners();
    _schedulePump();
  }

  /// stalled 여정: 같은 파일을 다시 고른 뒤 HEAD offset부터 PATCH.
  Future<void> resumeUpload({
    required String uploadId,
    required String uploadUrl,
    required CameraRecordingFile file,
    required int expectedBytes,
    required String expectedFileName,
  }) async {
    if (uploadId.isEmpty || uploadUrl.isEmpty) {
      throw const AssetUploadException('uploadId가 없습니다.');
    }
    if (file.fileName.trim() != expectedFileName.trim()) {
      throw AssetUploadException(
        '파일 이름이 다릅니다. 기대: $expectedFileName, 선택: ${file.fileName}',
      );
    }
    if (expectedBytes > 0 && file.byteLength != expectedBytes) {
      throw AssetUploadException(
        '파일 크기가 다릅니다. 기대: $expectedBytes, 선택: ${file.byteLength}',
      );
    }
    final offset = await _repository.tusUploadOffset(uploadUrl: uploadUrl);
    _idSeq += 1;
    final localId = 'r$_idSeq';
    _jobs.insert(
      0,
      AppUploadJob(
        localId: localId,
        fileName: file.fileName,
        uploadUrl: uploadUrl,
        uploadId: uploadId,
        traceId: '',
        file: file,
        status: AppUploadJobStatus.uploading,
        progressPercent: expectedBytes == 0
            ? 0
            : offset * 100.0 / expectedBytes,
      ),
    );
    _syncBeforeUnload();
    notifyListeners();
    _activeWorkers += 1;
    try {
      await _repository.continueTusUpload(
        uploadUrl: uploadUrl,
        uploadId: uploadId,
        file: file,
        startOffset: offset,
        onProgress: (percent) => _updateJob(
          localId,
          (job) => job.copyWith(
            status: AppUploadJobStatus.uploading,
            progressPercent: percent,
          ),
        ),
      );
      _updateJob(
        localId,
        (job) => job.copyWith(
          status: AppUploadJobStatus.completed,
          progressPercent: 100,
          message: '',
        ),
      );
    } catch (error) {
      _updateJob(
        localId,
        (job) => job.copyWith(
          status: AppUploadJobStatus.failed,
          message: error.toString(),
        ),
      );
      rethrow;
    } finally {
      _activeWorkers -= 1;
      _syncBeforeUnload();
      _schedulePump();
    }
  }

  void _schedulePump() {
    if (_pumpScheduled) {
      return;
    }
    _pumpScheduled = true;
    scheduleMicrotask(() {
      _pumpScheduled = false;
      unawaited(_pump());
    });
  }

  Future<void> _pump() async {
    while (_activeWorkers < maxConcurrent) {
      final index = _jobs.indexWhere(
        (job) => job.status == AppUploadJobStatus.queued,
      );
      if (index < 0) {
        break;
      }
      final job = _jobs[index];
      _activeWorkers += 1;
      _updateJob(
        job.localId,
        (current) => current.copyWith(status: AppUploadJobStatus.uploading),
      );
      unawaited(_runJob(job));
    }
  }

  Future<void> _runJob(AppUploadJob job) async {
    try {
      await _repository.continueTusUpload(
        uploadUrl: job.uploadUrl,
        uploadId: job.uploadId,
        file: job.file,
        onProgress: (percent) => _updateJob(
          job.localId,
          (current) => current.copyWith(progressPercent: percent),
        ),
      );
      _updateJob(
        job.localId,
        (current) => current.copyWith(
          status: AppUploadJobStatus.completed,
          progressPercent: 100,
          message: '',
        ),
      );
    } catch (error) {
      _updateJob(
        job.localId,
        (current) => current.copyWith(
          status: AppUploadJobStatus.failed,
          message: error.toString(),
        ),
      );
    } finally {
      _activeWorkers -= 1;
      _syncBeforeUnload();
      _schedulePump();
    }
  }

  void _updateJob(
    String localId,
    AppUploadJob Function(AppUploadJob job) update,
  ) {
    final index = _jobs.indexWhere((job) => job.localId == localId);
    if (index < 0) {
      return;
    }
    _jobs[index] = update(_jobs[index]);
    notifyListeners();
  }

  void _syncBeforeUnload() {
    if (!kIsWeb) {
      return;
    }
    if (isTransferring) {
      _beforeUnloadRemover ??= installUploadBeforeUnload();
      return;
    }
    _beforeUnloadRemover?.call();
    _beforeUnloadRemover = null;
  }
}
