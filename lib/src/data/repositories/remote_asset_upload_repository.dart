import 'dart:convert';

import 'package:fixnum/fixnum.dart';
import 'package:flutter/foundation.dart';

import '../../domain/entities/asset_upload.dart';
import '../../domain/entities/camera_recording.dart';
import '../../domain/entities/screen_comment.dart';
import '../../domain/entities/upload_data_type.dart';
import '../../domain/repositories/asset_upload_repository.dart';
import '../datasources/asset_file_picker.dart';
import '../datasources/asset_json_post.dart';
import '../datasources/asset_multipart_upload.dart';
import '../datasources/asset_tus_upload.dart';
import '../datasources/generated/google/protobuf/struct.pb.dart';
import '../datasources/generated/google/protobuf/timestamp.pb.dart';
import '../datasources/generated/mediatag/asset/v1/asset.pb.dart' as asset_pb;
import '../datasources/generated/mediatag/run/v1/run.pbenum.dart' as run_pb;
import '../datasources/generated/mediatag/work/v1/work.pb.dart' as work_pb;
import '../datasources/generated/mediatag/work/v1/work.pbenum.dart'
    as work_enum;
import '../datasources/remote/media_tag_data_source.dart';
import 'proto_id.dart';

typedef AssetMultipartUpload =
    Future<String> Function({
      required String url,
      required String metadata,
      required String fileName,
      required String mimeType,
      required Uint8List bytes,
      String? bearerToken,
    });

class RemoteAssetUploadRepository implements AssetUploadRepository {
  RemoteAssetUploadRepository(
    this._mediaTag, [
    this._upload = uploadAssetMultipart,
  ]);

  final MediaTagDataSource _mediaTag;
  final AssetMultipartUpload _upload;

  @override
  Future<AssetUploadResult> upload({
    required String jobId,
    required DateTime timeOrigin,
    required CameraRecordingFile file,
  }) {
    return uploadFile(
      jobId: jobId,
      passId: '',
      equipmentId: '',
      timeOrigin: timeOrigin,
      file: file,
    );
  }

  @override
  Future<AssetUploadFormats> listUploadFormats() async {
    final response = await _mediaTag.assetService.listUploadFormats(
      asset_pb.ListUploadFormatsRequest(),
    );
    return AssetUploadFormats(
      formats: [
        for (final format in response.formats)
          AssetUploadFormat(
            label: format.label.isEmpty ? format.name : format.label,
            extensions: format.extensions,
            steps: format.steps,
            timeOriginRequired: format.timeOriginRequired,
          ),
      ],
      maxBytes: response.maxBytes.toInt(),
    );
  }

  @override
  Future<List<UploadDataType>> listDataTypes({
    bool includeInactive = false,
  }) async {
    final response = await _mediaTag.workService.listDataTypes(
      work_pb.ListDataTypesRequest(includeInactive: includeInactive),
    );
    return [
      for (final item in response.dataTypes)
        UploadDataType(
          dataTypeId: idText(item.dataTypeId),
          dataTypeName: item.dataTypeName.trim(),
          matchFileName: item.matchFileName.trim(),
          matchKindName: item.matchKind.toString(),
          placement:
              item.placement ==
                  work_enum.DataTypePlacement.DATA_TYPE_PLACEMENT_ANCHOR_START
              ? UploadDataTypePlacement.anchorStart
              : UploadDataTypePlacement.recorded,
          inactive: item.inactive,
        ),
    ];
  }

  @override
  Future<CameraRecordingFile?> pickFile() => pickAssetFile();

  @override
  Future<AssetPickResult> pickFiles() => pickAssetFiles();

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
  }) async {
    try {
      final metadata = _metadataJson(
        jobId: jobId,
        passId: passId,
        equipmentId: equipmentId,
        timeOrigin: timeOrigin,
        subject: subject,
        situation: situation,
        dataTypeId: dataTypeId,
        fileModifiedAt: file.lastModifiedAt,
      );
      final sent = await _send(
        file: file,
        metadata: metadata,
        onProgress: onProgress,
      );
      return _resultFrom(sent.body, file.fileName, headerTraceId: sent.traceId);
    } on AssetUploadException {
      rethrow;
    } catch (error) {
      throw AssetUploadException(error.toString());
    }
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
  }) async {
    if (file.isEmpty) {
      throw const AssetUploadException('업로드할 파일이 비어 있습니다.');
    }
    try {
      final metadata = _metadataJson(
        jobId: jobId,
        passId: passId,
        equipmentId: equipmentId,
        timeOrigin: timeOrigin,
        subject: subject,
        situation: situation,
        dataTypeId: dataTypeId,
        fileModifiedAt: file.lastModifiedAt,
      );
      final created = await createTusUpload(
        endpoint: _mediaTag.resolveContentUrl('/uploads/'),
        metadataJson: metadata,
        fileName: file.fileName,
        totalBytes: file.byteLength,
        bearerToken: _mediaTag.sessionToken,
      );
      return TusUploadSession(
        uploadUrl: created.uploadUrl,
        uploadId: created.uploadId,
        traceId: created.traceId,
      );
    } on UnsupportedError {
      throw const AssetUploadException('이어 올리기는 웹에서만 지원합니다.');
    } on AssetUploadException {
      rethrow;
    } catch (error) {
      throw AssetUploadException(error.toString());
    }
  }

  @override
  Future<AssetUploadResult> continueTusUpload({
    required String uploadUrl,
    required String uploadId,
    required CameraRecordingFile file,
    int startOffset = 0,
    void Function(double progressPercent)? onProgress,
  }) async {
    if (uploadId.isEmpty || uploadUrl.isEmpty) {
      throw const AssetUploadException('uploadId가 없습니다.');
    }
    if (file.isEmpty) {
      throw const AssetUploadException('업로드할 파일이 비어 있습니다.');
    }
    try {
      final body = await patchTusUpload(
        uploadUrl: uploadUrl,
        assetsUrl: _mediaTag.resolveContentUrl('/assets'),
        uploadId: uploadId,
        totalBytes: file.byteLength,
        readRange: (start, end) => file.readBytes(start: start, end: end),
        startOffset: startOffset,
        bearerToken: _mediaTag.sessionToken,
        onProgress: onProgress,
      );
      return _resultFrom(body, file.fileName);
    } on UnsupportedError {
      throw const AssetUploadException('이어 올리기는 웹에서만 지원합니다.');
    } on AssetUploadException {
      rethrow;
    } catch (error) {
      throw AssetUploadException(error.toString());
    }
  }

  @override
  Future<int> tusUploadOffset({required String uploadUrl}) async {
    if (uploadUrl.isEmpty) {
      throw const AssetUploadException('업로드 주소가 없습니다.');
    }
    try {
      return await headTusOffset(
        uploadUrl: uploadUrl,
        bearerToken: _mediaTag.sessionToken,
      );
    } on UnsupportedError {
      throw const AssetUploadException('이어 올리기는 웹에서만 지원합니다.');
    } catch (error) {
      throw AssetUploadException(error.toString());
    }
  }

  @override
  String tusUploadUrl({required String uploadId}) {
    final id = uploadId.trim();
    if (id.isEmpty) {
      return '';
    }
    return _mediaTag.resolveContentUrl('/uploads/$id');
  }

  Future<({String body, String traceId})> _send({
    required CameraRecordingFile file,
    required String metadata,
    void Function(double progressPercent)? onProgress,
  }) async {
    final assetsUrl = _mediaTag.resolveContentUrl('/assets');
    final bearerToken = _mediaTag.sessionToken;
    try {
      final created = await createTusUpload(
        endpoint: _mediaTag.resolveContentUrl('/uploads/'),
        metadataJson: metadata,
        fileName: file.fileName,
        totalBytes: file.byteLength,
        bearerToken: bearerToken,
      );
      final body = await patchTusUpload(
        uploadUrl: created.uploadUrl,
        assetsUrl: assetsUrl,
        uploadId: created.uploadId,
        totalBytes: file.byteLength,
        readRange: (start, end) => file.readBytes(start: start, end: end),
        bearerToken: bearerToken,
        onProgress: onProgress,
      );
      return (body: body, traceId: created.traceId);
    } on UnsupportedError {
      // 비웹 — multipart. 메모리에 없으면 전부 읽는다.
      final bytes = file.bytes.isNotEmpty
          ? file.bytes
          : await file.readAllBytes();
      final body = await _upload(
        url: assetsUrl,
        metadata: metadata,
        fileName: file.fileName,
        mimeType: file.mimeType,
        bytes: bytes,
        bearerToken: bearerToken,
      );
      return (body: body, traceId: '');
    }
  }

  String _metadataJson({
    required String jobId,
    required String passId,
    required String equipmentId,
    required DateTime? timeOrigin,
    required String subject,
    required String situation,
    String dataTypeId = '',
    DateTime? fileModifiedAt,
  }) {
    final subjectText = subject.trim();
    final situationText = situation.trim();
    return jsonEncode({
      if (_hasId(jobId)) 'jobId': jobId,
      if (_hasId(passId)) 'passId': passId,
      if (_hasId(equipmentId)) 'equipmentId': equipmentId,
      if (_hasId(dataTypeId)) 'dataTypeId': dataTypeId,
      if (timeOrigin != null)
        'timeOrigin': timeOrigin.toUtc().toIso8601String(),
      if (fileModifiedAt != null)
        'fileModifiedAt': fileModifiedAt.toUtc().toIso8601String(),
      if (subjectText.isNotEmpty) 'subject': subjectText,
      if (situationText.isNotEmpty) 'situation': situationText,
    });
  }

  AssetUploadResult _resultFrom(
    String body,
    String fallbackName, {
    String headerTraceId = '',
  }) {
    final decoded = jsonDecode(body);
    if (decoded is! Map || decoded['asset'] is! Map) {
      throw const AssetUploadException('업로드 응답에 파일 정보가 없습니다.');
    }
    final asset = decoded['asset'] as Map;
    final assetId = _text(asset['assetId']);
    if (assetId.isEmpty) {
      throw const AssetUploadException('업로드 응답에 파일 번호가 없습니다.');
    }
    final warnings = decoded['warnings'];
    final duplicates = decoded['duplicateOf'];
    final jsonTraceId = _text(decoded['traceId']);
    final runId = _text(decoded['runId']);
    final traceSource = headerTraceId.isNotEmpty
        ? 'header'
        : (jsonTraceId.isNotEmpty ? 'json' : 'none');
    final traceId =
        headerTraceId.isNotEmpty ? headerTraceId : jsonTraceId;
    if (kDebugMode) {
      debugPrint(
        '[upload] resolved traceId=${traceId.isEmpty ? '(empty)' : traceId} '
        '($traceSource) runId=${runId.isEmpty ? '(empty)' : runId}',
      );
    }
    return AssetUploadResult(
      assetId: assetId,
      fileName: _text(asset['fileName']).isEmpty
          ? fallbackName
          : _text(asset['fileName']),
      runId: runId,
      traceId: traceId,
      warnings: warnings is List
          ? [for (final warning in warnings) warning.toString()]
          : const [],
      duplicateAssetIds: duplicates is List
          ? [for (final id in duplicates) id.toString()]
          : const [],
    );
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
  }) async {
    if (uploadId.isEmpty) {
      throw const AssetUploadException('uploadId가 없습니다.');
    }
    try {
      final metadata = <String, Object?>{
        'uploadId': uploadId,
        ...jsonDecode(
              _metadataJson(
                jobId: jobId,
                passId: passId,
                equipmentId: equipmentId,
                timeOrigin: timeOrigin,
                subject: subject,
                situation: situation,
                dataTypeId: dataTypeId,
                fileModifiedAt: fileModifiedAt,
              ),
            )
            as Map<String, dynamic>,
      };
      final metadataJson = jsonEncode(metadata);
      final body = await _postJsonAssets(metadataJson);
      return _resultFrom(body, fallbackFileName);
    } on AssetUploadException {
      rethrow;
    } catch (error) {
      throw AssetUploadException(error.toString());
    }
  }

  Future<String> _postJsonAssets(String jsonBody) async {
    return postAssetJson(
      url: _mediaTag.resolveContentUrl('/assets'),
      jsonBody: jsonBody,
      bearerToken: _mediaTag.sessionToken,
    );
  }

  @override
  Future<String> retryPostprocess({required String assetId}) async {
    if (!_hasId(assetId)) {
      throw const AssetUploadException('다시 걸 파일 번호가 없습니다.');
    }
    try {
      final response = await _mediaTag.assetService.retryPostprocess(
        asset_pb.RetryPostprocessRequest(assetId: protoId(assetId)),
      );
      final runId = idText(response.runId);
      if (runId.isEmpty) {
        throw const AssetUploadException('후처리 재시도 응답에 실행 번호가 없습니다.');
      }
      return runId;
    } on AssetUploadException {
      rethrow;
    } catch (error) {
      throw AssetUploadException(error.toString());
    }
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
  }) async {
    final rows = ListValue();
    rows.mergeFromProto3Json(context);
    try {
      final response = await _mediaTag.assetService.createComment(
        asset_pb.CreateCommentRequest(
          jobId: protoId(jobId),
          passId: protoId(passId),
          audioAssetId: protoId(audioAssetId),
          videoAssetId: protoId(videoAssetId),
          body: body.trim(),
          startedAt: Timestamp.fromDateTime(startedAt.toUtc()),
          context: rows,
        ),
      );
      return _screenComment(response.comment);
    } on AssetUploadException {
      rethrow;
    } catch (error) {
      throw AssetUploadException(error.toString());
    }
  }

  @override
  Future<List<ScreenComment>> listScreenComments({
    String jobId = '',
    String assetId = '',
    String commentId = '',
  }) async {
    try {
      final response = await _mediaTag.assetService.listComments(
        asset_pb.ListCommentsRequest(
          jobId: protoId(jobId),
          assetId: protoId(assetId),
          commentId: protoId(commentId),
          pageSize: 50,
        ),
      );
      return [for (final comment in response.comments) _screenComment(comment)];
    } catch (error) {
      throw AssetUploadException(error.toString());
    }
  }

  @override
  Future<ScreenComment> updateScreenComment({
    required String commentId,
    required String body,
  }) async {
    try {
      final response = await _mediaTag.assetService.updateComment(
        asset_pb.UpdateCommentRequest(
          commentId: protoId(commentId),
          body: body.trim(),
        ),
      );
      return _screenComment(response.comment);
    } on AssetUploadException {
      rethrow;
    } catch (error) {
      throw AssetUploadException(error.toString());
    }
  }

  @override
  Future<void> deleteScreenComment({required String commentId}) async {
    try {
      await _mediaTag.assetService.deleteComment(
        asset_pb.DeleteCommentRequest(commentId: protoId(commentId)),
      );
    } on AssetUploadException {
      rethrow;
    } catch (error) {
      throw AssetUploadException(error.toString());
    }
  }

  ScreenComment _screenComment(asset_pb.Comment comment) {
    final hasRun = comment.hasStt() && comment.stt.runId != Int64.ZERO;
    final hasAudio = comment.audioAssetId != Int64.ZERO;
    final sttKind = hasRun
        ? _sttKind(comment.stt.status)
        : (hasAudio
              ? ScreenCommentSttKind.missing
              : ScreenCommentSttKind.notRun);
    final rawContext = comment.context.toProto3Json();
    final contextRows = rawContext is List ? rawContext : const <Object?>[];
    final playback = screenCommentPlayback(contextRows);
    final contextSummary = screenCommentContextSummary(contextRows);
    final chart = screenCommentChart(contextRows);
    return ScreenComment(
      commentId: idText(comment.commentId),
      body: comment.body.trim(),
      sttLabel: screenCommentSttLabel(sttKind),
      sttMessage: hasRun ? comment.stt.errorMessage.trim() : '',
      playClipId: playback.clipId,
      playheadNs: playback.playheadNs,
      videoAssetId: idText(comment.videoAssetId),
      createdByDisplayName:
          comment.hasCreatedBy() ? comment.createdBy.displayName : '',
      updatedByDisplayName:
          comment.hasUpdatedBy() ? comment.updatedBy.displayName : '',
      createdByAccountId:
          comment.hasCreatedBy() ? comment.createdBy.accountId.toInt() : 0,
      updatedByAccountId:
          comment.hasUpdatedBy() ? comment.updatedBy.accountId.toInt() : 0,
      contextScreen: contextSummary.screen,
      contextMediaAssetId: contextSummary.mediaAssetId,
      chartKind: chart.kind,
      chartChannel: chart.channel,
      chartUnit: chart.unit,
      createdAt: comment.hasCreatedAt()
          ? comment.createdAt.toDateTime().toLocal()
          : null,
      updatedAt: comment.hasUpdatedAt()
          ? comment.updatedAt.toDateTime().toLocal()
          : null,
    );
  }

  ScreenCommentSttKind _sttKind(run_pb.RunStatus status) {
    switch (status) {
      case run_pb.RunStatus.RUN_STATUS_QUEUED:
        return ScreenCommentSttKind.queued;
      case run_pb.RunStatus.RUN_STATUS_RUNNING:
        return ScreenCommentSttKind.running;
      case run_pb.RunStatus.RUN_STATUS_SUCCEEDED:
        return ScreenCommentSttKind.succeeded;
      case run_pb.RunStatus.RUN_STATUS_FAILED:
        return ScreenCommentSttKind.failed;
      case run_pb.RunStatus.RUN_STATUS_CANCELED:
        return ScreenCommentSttKind.canceled;
      case run_pb.RunStatus.RUN_STATUS_UNSPECIFIED:
        return ScreenCommentSttKind.missing;
    }
    return ScreenCommentSttKind.missing;
  }

  bool _hasId(String id) => id.isNotEmpty && id != '0';

  String _text(Object? value) => value?.toString().trim() ?? '';
}
