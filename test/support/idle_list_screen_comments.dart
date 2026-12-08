import 'package:weld_dashboard/src/domain/entities/asset_upload.dart';
import 'package:weld_dashboard/src/domain/entities/camera_recording.dart';
import 'package:weld_dashboard/src/domain/entities/screen_comment.dart';
import 'package:weld_dashboard/src/domain/entities/upload_data_type.dart';
import 'package:weld_dashboard/src/domain/repositories/asset_upload_repository.dart';
import 'package:weld_dashboard/src/domain/use_cases/list_screen_comments_use_case.dart';

ListScreenCommentsUseCase idleListScreenCommentsUseCase() {
  return ListScreenCommentsUseCase(const _IdleAssetUploadRepository());
}

class _IdleAssetUploadRepository implements AssetUploadRepository {
  const _IdleAssetUploadRepository();

  @override
  Future<List<ScreenComment>> listScreenComments({
    String jobId = '',
    String assetId = '',
    String commentId = '',
  }) async {
    return const [];
  }

  @override
  Future<ScreenComment> createScreenComment({
    String jobId = '',
    String passId = '',
    String audioAssetId = '',
    String videoAssetId = '',
    String body = '',
    required DateTime startedAt,
    required List<Map<String, Object?>> context,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<ScreenComment> updateScreenComment({
    required String commentId,
    required String body,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<void> deleteScreenComment({required String commentId}) {
    throw UnimplementedError();
  }

  @override
  Future<AssetUploadResult> upload({
    required String jobId,
    required DateTime timeOrigin,
    required CameraRecordingFile file,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<AssetUploadFormats> listUploadFormats() {
    throw UnimplementedError();
  }

  @override
  Future<List<UploadDataType>> listDataTypes({bool includeInactive = false}) {
    throw UnimplementedError();
  }

  @override
  Future<CameraRecordingFile?> pickFile() {
    throw UnimplementedError();
  }

  @override
  Future<AssetPickResult> pickFiles() {
    throw UnimplementedError();
  }

  @override
  Future<AssetUploadResult> uploadFile({
    required String jobId,
    required String passId,
    required String equipmentId,
    required DateTime? timeOrigin,
    required CameraRecordingFile file,
    String subject = '',
    String situation = '',
    String dataTypeId = '',
    void Function(double progressPercent)? onProgress,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<TusUploadSession> startTusUpload({
    required String jobId,
    required String passId,
    required String equipmentId,
    required DateTime? timeOrigin,
    required CameraRecordingFile file,
    String subject = '',
    String situation = '',
    String dataTypeId = '',
  }) {
    throw UnimplementedError();
  }

  @override
  Future<AssetUploadResult> continueTusUpload({
    required String uploadUrl,
    required String uploadId,
    required CameraRecordingFile file,
    int startOffset = 0,
    void Function(double progressPercent)? onProgress,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<int> tusUploadOffset({required String uploadUrl}) {
    throw UnimplementedError();
  }

  @override
  String tusUploadUrl({required String uploadId}) {
    throw UnimplementedError();
  }

  @override
  Future<AssetUploadResult> registerUploaded({
    required String uploadId,
    required String jobId,
    required String passId,
    required String equipmentId,
    required DateTime? timeOrigin,
    String subject = '',
    String situation = '',
    String dataTypeId = '',
    String fallbackFileName = '',
    DateTime? fileModifiedAt,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<String> retryPostprocess({required String assetId}) {
    throw UnimplementedError();
  }
}
