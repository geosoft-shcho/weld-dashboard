import '../entities/asset_upload.dart';
import '../entities/camera_recording.dart';
import '../entities/upload_data_type.dart';
import '../repositories/asset_upload_repository.dart';

class UploadAssetUseCase {
  const UploadAssetUseCase(this._repository);

  final AssetUploadRepository _repository;

  Future<AssetUploadResult> execute({
    required String jobId,
    required DateTime timeOrigin,
    required CameraRecordingFile file,
  }) {
    if (jobId.isEmpty) {
      throw const AssetUploadException('작업을 열지 못했습니다.');
    }
    if (file.isEmpty) {
      throw const AssetUploadException('업로드할 파일이 비어 있습니다.');
    }
    return _repository.upload(jobId: jobId, timeOrigin: timeOrigin, file: file);
  }

  Future<CameraRecordingFile?> pickFile() => _repository.pickFile();

  Future<AssetPickResult> pickFiles() => _repository.pickFiles();

  Future<List<UploadDataType>> listDataTypes({bool includeInactive = false}) {
    return _repository.listDataTypes(includeInactive: includeInactive);
  }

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
    if (file.isEmpty) {
      throw const AssetUploadException('업로드할 파일이 비어 있습니다.');
    }
    return _repository.uploadFile(
      jobId: jobId,
      passId: passId,
      equipmentId: equipmentId,
      timeOrigin: timeOrigin,
      file: file,
      subject: subject,
      situation: situation,
      dataTypeId: dataTypeId,
      commentId: commentId,
      onProgress: onProgress,
    );
  }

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
    return _repository.startTusUpload(
      jobId: jobId,
      passId: passId,
      equipmentId: equipmentId,
      timeOrigin: timeOrigin,
      file: file,
      subject: subject,
      situation: situation,
      dataTypeId: dataTypeId,
      commentId: commentId,
    );
  }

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
    return _repository.registerUploaded(
      uploadId: uploadId,
      jobId: jobId,
      passId: passId,
      equipmentId: equipmentId,
      timeOrigin: timeOrigin,
      subject: subject,
      situation: situation,
      dataTypeId: dataTypeId,
      commentId: commentId,
      fallbackFileName: fallbackFileName,
      fileModifiedAt: fileModifiedAt,
    );
  }
}
