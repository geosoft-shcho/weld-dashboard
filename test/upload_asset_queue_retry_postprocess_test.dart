import 'package:flutter_test/flutter_test.dart';
import 'package:weld_dashboard/src/domain/entities/asset_upload.dart';
import 'package:weld_dashboard/src/domain/entities/lookup_page.dart';
import 'package:weld_dashboard/src/domain/entities/screen_comment.dart';
import 'package:weld_dashboard/src/domain/entities/camera_recording.dart';
import 'package:weld_dashboard/src/domain/entities/upload_data_type.dart';
import 'package:weld_dashboard/src/domain/entities/tool_run.dart';
import 'package:weld_dashboard/src/domain/entities/upload_trace.dart';
import 'package:weld_dashboard/src/domain/repositories/asset_upload_repository.dart';
import 'package:weld_dashboard/src/domain/repositories/tool_run_repository.dart';
import 'package:weld_dashboard/src/domain/repositories/trace_repository.dart';
import 'package:weld_dashboard/src/domain/use_cases/upload_asset_queue_use_case.dart';

void main() {
  test(
    'retryPostprocess calls RetryPostprocess then GetRun until succeeded',
    () async {
      final upload = _FakeUploadRepository(runId: '91');
      final tools = _FakeToolRunRepository(
        snapshots: [
          const ToolRunSnapshot(
            runId: '91',
            toolId: '9',
            status: ToolRunStatus.queued,
            errorMessage: '',
          ),
          const ToolRunSnapshot(
            runId: '91',
            toolId: '9',
            status: ToolRunStatus.running,
            errorMessage: '',
            progressPercent: 40,
          ),
          const ToolRunSnapshot(
            runId: '91',
            toolId: '9',
            status: ToolRunStatus.succeeded,
            errorMessage: '',
            progressPercent: 100,
          ),
        ],
      );
      final useCase = UploadAssetQueueUseCase(
        upload,
        tools,
        _FakeTraceRepository(),
      );
      final updates = <AssetUploadItemStatus>[];

      final result = await useCase.retryPostprocess(
        assetId: '128',
        base: const AssetUploadQueueItem(
          localId: 'row-1',
          fileName: 'take.webm',
          status: AssetUploadItemStatus.postprocessFailed,
          message: '이전 실패',
          result: AssetUploadResult(
            assetId: '128',
            fileName: 'take.webm',
            runId: '77',
          ),
        ),
        onItemUpdated: (item) => updates.add(item.status),
      );

      expect(upload.retryAssetIds, ['128']);
      expect(tools.getRunIds, ['91', '91', '91']);
      expect(updates, [
        AssetUploadItemStatus.postprocessQueued,
        AssetUploadItemStatus.postprocessQueued,
        AssetUploadItemStatus.postprocessRunning,
        AssetUploadItemStatus.completed,
      ]);
      expect(result.status, AssetUploadItemStatus.completed);
      expect(result.result?.runId, '91');
      expect(result.message, isEmpty);
    },
  );

  test(
    'retryPostprocess failure stays postprocessFailed with message',
    () async {
      final upload = _FakeUploadRepository(
        error: const AssetUploadException('다시 걸 수 없음'),
      );
      final tools = _FakeToolRunRepository(snapshots: const []);
      final useCase = UploadAssetQueueUseCase(
        upload,
        tools,
        _FakeTraceRepository(),
      );
      final updates = <AssetUploadQueueItem>[];

      final result = await useCase.retryPostprocess(
        assetId: '128',
        base: const AssetUploadQueueItem(
          localId: 'row-1',
          fileName: 'take.webm',
          status: AssetUploadItemStatus.postprocessFailed,
          result: AssetUploadResult(
            assetId: '128',
            fileName: 'take.webm',
            runId: '77',
          ),
        ),
        onItemUpdated: updates.add,
      );

      expect(upload.retryAssetIds, ['128']);
      expect(tools.getRunIds, isEmpty);
      expect(result.status, AssetUploadItemStatus.postprocessFailed);
      expect(result.message, contains('다시 걸 수 없음'));
      expect(updates.single.status, AssetUploadItemStatus.postprocessFailed);
    },
  );
}

class _FakeUploadRepository implements AssetUploadRepository {
  _FakeUploadRepository({this.runId = '', this.error});

  final String runId;
  final AssetUploadException? error;
  final List<String> retryAssetIds = [];

  @override
  Future<String> retryPostprocess({required String assetId}) async {
    retryAssetIds.add(assetId);
    final thrown = error;
    if (thrown != null) {
      throw thrown;
    }
    return runId;
  }

  @override
  Future<AssetUploadFormats> listUploadFormats() {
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
  Future<List<UploadDataType>> listDataTypes({bool includeInactive = false}) {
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
    String commentId = '',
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
  String tusUploadUrl({required String uploadId}) => '';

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
    String commentId = '',
    String fallbackFileName = '',
    DateTime? fileModifiedAt,
  }) {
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
  Future<ScreenComment> createScreenComment({
    String jobId = '',
    String passId = '',
    String audioAssetId = '',
    String videoAssetId = '',
    String body = '',
    DateTime? startedAt,
    List<Map<String, Object?>> context = const [],
    List<ScreenCommentTarget> targets = const [],
    List<ScreenCommentNote> notes = const [],
    String parentCommentId = '',
    String labelValueId = '',
    String authorAccountId = '',
  }) {
    throw UnimplementedError();
  }

  @override
  Future<ScreenComment?> getScreenComment({required String commentId}) async =>
      null;

  @override
  Future<LookupPage<ScreenComment>> listScreenCommentsPage({
    String jobId = '',
    String assetId = '',
    String commentId = '',
    String passId = '',
    String clipId = '',
    bool onTimeline = false,
    bool includePlacements = false,
    bool includePending = false,
    int? assetStartNs,
    int? assetEndNs,
    List<String> labelValueIds = const [],
    ScreenCommentOrigin? origin,
    String bodyQuery = '',
    String authorQuery = '',
    int pageSize = 50,
    String pageToken = '',
  }) async => const LookupPage<ScreenComment>(items: [], nextPageToken: '');

  @override
  Future<List<ScreenComment>> listScreenComments({
    String jobId = '',
    String assetId = '',
    String commentId = '',
    String passId = '',
    String clipId = '',
    bool onTimeline = false,
    bool includePlacements = false,
    bool includePending = false,
    int? assetStartNs,
    int? assetEndNs,
    List<String> labelValueIds = const [],
    ScreenCommentOrigin? origin,
    String bodyQuery = '',
    String authorQuery = '',
  }) {
    throw UnimplementedError();
  }

  @override
  Future<ScreenComment> updateScreenComment({
    required String commentId,
    String? body,
    List<ScreenCommentNote>? notes,
    List<ScreenCommentTarget>? targets,
    String? labelValueId,
    List<Map<String, Object?>>? context,
    String? authorAccountId,
    List<String> updateMask = const [],
  }) {
    throw UnimplementedError();
  }

  @override
  Future<void> deleteScreenComment({required String commentId}) {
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
    String commentId = '',
    void Function(double progressPercent)? onProgress,
  }) {
    throw UnimplementedError();
  }
}

class _FakeToolRunRepository implements ToolRunRepository {
  _FakeToolRunRepository({required this.snapshots});

  final List<ToolRunSnapshot> snapshots;
  final List<String> getRunIds = [];
  var _index = 0;

  @override
  Future<ToolRunSnapshot> getRun({required String runId}) async {
    getRunIds.add(runId);
    if (_index >= snapshots.length) {
      return snapshots.last;
    }
    return snapshots[_index++];
  }

  @override
  Future<ToolRunSnapshot> cancelRun({required String runId}) {
    throw UnimplementedError();
  }

  @override
  Future<List<ToolRunQueue>> getQueue() async => const [];

  @override
  Future<List<InferenceTool>> listEnabledTools({bool includeDisabled = false}) {
    throw UnimplementedError();
  }

  @override
  Future<List<ToolRunSnapshot>> listJobRuns({required String jobId}) {
    throw UnimplementedError();
  }

  @override
  Future<ToolRunSnapshot> startRun({
    required String toolId,
    required ToolRunTargetKind kind,
    required String targetId,
  }) {
    throw UnimplementedError();
  }
}

class _FakeTraceRepository implements TraceRepository {
  @override
  Future<TraceListPage> listTraces({
    int pageSize = 50,
    String pageToken = '',
    UploadTraceStatus? status,
    bool mine = false,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<int> countTraces({required UploadTraceStatus status}) async => 0;

  @override
  Future<TraceSnapshot> getTrace({required String traceId}) {
    throw UnimplementedError();
  }
}
