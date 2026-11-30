import '../entities/asset_upload.dart';
import '../entities/camera_recording.dart';
import '../entities/screen_comment.dart';

abstract class AssetUploadRepository {
  Future<AssetUploadResult> upload({
    required String jobId,
    required DateTime timeOrigin,
    required CameraRecordingFile file,
  });

  Future<AssetUploadFormats> listUploadFormats();

  Future<CameraRecordingFile?> pickFile();

  Future<AssetPickResult> pickFiles();

  Future<AssetUploadResult> uploadFile({
    required String jobId,
    required String passId,
    required String equipmentId,
    required DateTime? timeOrigin,
    required CameraRecordingFile file,
    String subject = '',
    String situation = '',
    void Function(double progressPercent)? onProgress,
  });

  /// tus로 이미 받은 파일을 재전송 없이 등록(§4.3).
  Future<AssetUploadResult> registerUploaded({
    required String uploadId,
    required String jobId,
    required String passId,
    required String equipmentId,
    required DateTime? timeOrigin,
    String subject = '',
    String situation = '',
    String fallbackFileName = '',
    DateTime? fileModifiedAt,
  });

  /// 실패한 후처리를 다시 건다. 반환값은 실행 번호(runId).
  Future<String> retryPostprocess({required String assetId});

  Future<ScreenComment> createScreenComment({
    String jobId = '',
    String passId = '',
    String audioAssetId = '',
    String videoAssetId = '',
    String body = '',
    required DateTime startedAt,
    required List<Map<String, Object?>> context,
  });

  /// jobId · assetId · commentId 중 하나만. 모두 비우면 전체.
  Future<List<ScreenComment>> listScreenComments({
    String jobId = '',
    String assetId = '',
    String commentId = '',
  });

  Future<ScreenComment> updateScreenComment({
    required String commentId,
    required String body,
  });

  Future<void> deleteScreenComment({required String commentId});
}
