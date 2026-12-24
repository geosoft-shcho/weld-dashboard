import 'dart:convert';

import 'package:connectrpc/connect.dart' as connect;
import 'package:fixnum/fixnum.dart';
import 'package:flutter/foundation.dart';

import '../../domain/entities/asset_upload.dart';
import '../../domain/entities/camera_recording.dart';
import '../../domain/entities/lookup_page.dart';
import '../../domain/entities/screen_comment.dart';
import '../../domain/entities/upload_data_type.dart';
import '../../domain/repositories/asset_upload_repository.dart';
import '../datasources/asset_file_picker.dart';
import '../datasources/asset_json_post.dart';
import '../datasources/asset_multipart_upload.dart';
import '../datasources/asset_tus_upload.dart';
import '../datasources/generated/google/protobuf/field_mask.pb.dart';
import '../datasources/generated/google/protobuf/struct.pb.dart';
import '../datasources/generated/google/protobuf/timestamp.pb.dart';
import '../datasources/generated/mediatag/asset/v1/asset.pb.dart' as asset_pb;
import '../datasources/generated/mediatag/comment/v1/comment.pb.dart'
    as comment_pb;
import '../datasources/generated/mediatag/comment/v1/comment.pbenum.dart'
    as comment_enum;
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
    String commentId = '',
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
        commentId: commentId,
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
    String commentId = '',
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
        commentId: commentId,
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
    String commentId = '',
    DateTime? fileModifiedAt,
  }) {
    final subjectText = subject.trim();
    final situationText = situation.trim();
    final hasComment = _hasId(commentId);
    return jsonEncode({
      if (!hasComment && _hasId(jobId)) 'jobId': jobId,
      if (!hasComment && _hasId(passId)) 'passId': passId,
      if (_hasId(equipmentId)) 'equipmentId': equipmentId,
      if (_hasId(dataTypeId)) 'dataTypeId': dataTypeId,
      if (hasComment) 'commentId': commentId,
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
    String commentId = '',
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
                commentId: commentId,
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
    List<String> sourceAssetIds = const [],
    String title = '',
    String body = '',
    DateTime? startedAt,
    List<Map<String, Object?>> context = const [],
    List<ScreenCommentTarget> targets = const [],
    String parentCommentId = '',
    List<String> labelValueIds = const [],
    String authorAccountId = '',
  }) async {
    try {
      final request = comment_pb.CreateCommentRequest(
        parentCommentId: protoId(parentCommentId),
        authorAccountId: protoId(authorAccountId),
      );
      request.sourceAssetIds.addAll([
        for (final id in sourceAssetIds)
          if (_hasId(id)) protoId(id),
      ]);
      request.labelValueIds.addAll([
        for (final id in labelValueIds)
          if (_hasId(id)) protoId(id),
      ]);
      if (title.trim().isNotEmpty) {
        request.title = title.trim();
      }
      if (body.trim().isNotEmpty) {
        request.body = body.trim();
      }
      if (startedAt != null) {
        request.startedAt = Timestamp.fromDateTime(startedAt.toUtc());
      }
      if (context.isNotEmpty) {
        final rows = ListValue();
        rows.mergeFromProto3Json(context);
        request.context = rows;
      }
      if (targets.isNotEmpty) {
        request.targets.addAll([
          for (final target in targets) _protoTarget(target),
        ]);
      }
      final response = await _mediaTag.commentService.createComment(request);
      return _screenComment(response.comment);
    } on AssetUploadException {
      rethrow;
    } catch (error) {
      throw AssetUploadException(error.toString());
    }
  }

  @override
  Future<ScreenComment?> getScreenComment({required String commentId}) async {
    try {
      final response = await _mediaTag.commentService.getComment(
        comment_pb.GetCommentRequest(commentId: protoId(commentId)),
      );
      if (!response.hasComment()) {
        return null;
      }
      return _screenComment(response.comment);
    } on connect.ConnectException catch (error) {
      if (error.code == connect.Code.notFound) {
        return null;
      }
      throw AssetUploadException(error.toString());
    } catch (error) {
      throw AssetUploadException(error.toString());
    }
  }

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
    int pageSize = 20,
    String pageToken = '',
  }) async {
    try {
      final request = comment_pb.ListCommentsRequest(
        jobId: protoId(jobId),
        assetId: protoId(assetId),
        commentId: protoId(commentId),
        passId: protoId(passId),
        clipId: protoId(clipId),
        onTimeline: onTimeline,
        includePlacements: includePlacements,
        includePending: includePending,
        pageSize: pageSize,
        pageToken: pageToken,
      );
      if (assetStartNs != null) {
        request.assetStartNs = Int64(assetStartNs);
      }
      if (assetEndNs != null) {
        request.assetEndNs = Int64(assetEndNs);
      }
      _applyListCommentFilters(
        request,
        labelValueIds: labelValueIds,
        origin: origin,
        bodyQuery: bodyQuery,
        authorQuery: authorQuery,
      );
      final response = await _mediaTag.commentService.listComments(request);
      return LookupPage<ScreenComment>(
        items: [for (final comment in response.comments) _screenComment(comment)],
        nextPageToken: response.nextPageToken,
        totalCount: response.totalCount,
      );
    } catch (error) {
      throw AssetUploadException(error.toString());
    }
  }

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
  }) async {
    try {
      final request = comment_pb.ListCommentsRequest(
        jobId: protoId(jobId),
        passId: protoId(passId),
        assetId: protoId(assetId),
        commentId: protoId(commentId),
        clipId: protoId(clipId),
        onTimeline: onTimeline,
        includePlacements: includePlacements,
        includePending: includePending,
        pageSize: 20,
      );
      if (assetStartNs != null) {
        request.assetStartNs = Int64(assetStartNs);
      }
      if (assetEndNs != null) {
        request.assetEndNs = Int64(assetEndNs);
      }
      _applyListCommentFilters(
        request,
        labelValueIds: labelValueIds,
        origin: origin,
        bodyQuery: bodyQuery,
        authorQuery: authorQuery,
      );
      final response = await _mediaTag.commentService.listComments(request);
      return [for (final comment in response.comments) _screenComment(comment)];
    } catch (error) {
      throw AssetUploadException(error.toString());
    }
  }

  @override
  Future<ScreenComment> updateScreenComment({
    required String commentId,
    String? title,
    String? body,
    List<ScreenCommentTarget>? targets,
    List<String>? labelValueIds,
    List<Map<String, Object?>>? context,
    String? authorAccountId,
    List<String> updateMask = const [],
  }) async {
    try {
      if (updateMask.isEmpty) {
        throw const AssetUploadException('고칠 내용이 없습니다.');
      }
      if (targets != null && targets.isEmpty) {
        throw const AssetUploadException('대상은 비울 수 없습니다.');
      }
      final request = comment_pb.UpdateCommentRequest(
        commentId: protoId(commentId),
        updateMask: FieldMask(paths: updateMask),
      );
      if (title != null) {
        request.title = title.trim();
      }
      if (body != null) {
        request.body = body.trim();
      }
      if (targets != null) {
        request.targets.addAll([
          for (final target in targets) _protoTarget(target),
        ]);
      }
      if (labelValueIds != null) {
        request.labelValueIds.addAll([
          for (final id in labelValueIds)
            if (_hasId(id)) protoId(id),
        ]);
      }
      if (context != null) {
        final rows = ListValue();
        rows.mergeFromProto3Json(context);
        request.context = rows;
      }
      if (authorAccountId != null) {
        request.authorAccountId = protoId(authorAccountId);
      }
      final response = await _mediaTag.commentService.updateComment(request);
      return _screenComment(response.comment);
    } on AssetUploadException {
      rethrow;
    } on connect.ConnectException catch (error) {
      final message = error.message.trim();
      throw AssetUploadException(
        message.isEmpty ? '코멘트를 고치지 못했습니다.' : message,
      );
    } catch (error) {
      throw AssetUploadException(error.toString());
    }
  }

  @override
  Future<void> deleteScreenComment({required String commentId}) async {
    try {
      await _mediaTag.commentService.deleteComment(
        comment_pb.DeleteCommentRequest(commentId: protoId(commentId)),
      );
    } on AssetUploadException {
      rethrow;
    } catch (error) {
      throw AssetUploadException(error.toString());
    }
  }

  ScreenComment _screenComment(comment_pb.Comment comment) {
    final sources = <ScreenCommentSource>[
      for (final source in comment.sources) ?_domainSource(source),
    ];
    final stt = _sttSummary(sources);
    final rawContext = comment.context.toProto3Json();
    final contextRows = rawContext is List ? rawContext : const <Object?>[];
    final targets = [
      for (final target in comment.targets) _domainTarget(target),
    ];
    final placements = [
      for (final placement in comment.placements) _domainPlacement(placement),
    ];
    final fromTargets = screenCommentPlaybackFromTargets(
      targets: targets,
      placements: placements,
    );
    final playback = fromTargets ?? screenCommentPlayback(contextRows);
    final contextSummary = screenCommentContextSummary(contextRows);
    final chart = screenCommentChart(contextRows);
    final jobPass = _jobPassFromTargets(targets);
    return ScreenComment(
      commentId: idText(comment.commentId),
      jobId: jobPass.jobId,
      passId: jobPass.passId,
      body: comment.body.trim(),
      title: comment.title.trim(),
      sttLabel: screenCommentSttLabel(stt.kind),
      sttMessage: stt.message,
      playClipId: playback.clipId,
      playheadNs: playback.playheadNs,
      sources: sources,
      createdByDisplayName:
          comment.hasCreatedBy() ? comment.createdBy.displayName : '',
      updatedByDisplayName:
          comment.hasUpdatedBy() ? comment.updatedBy.displayName : '',
      createdByAccountId:
          comment.hasCreatedBy() ? comment.createdBy.accountId.toInt() : 0,
      updatedByAccountId:
          comment.hasUpdatedBy() ? comment.updatedBy.accountId.toInt() : 0,
      authorDisplayName:
          comment.hasAuthor() ? comment.author.displayName : '',
      authorAccountId:
          comment.hasAuthor() ? comment.author.accountId.toInt() : 0,
      origin: _commentOrigin(comment.origin),
      runId: idText(comment.runId),
      externalId: comment.externalId.trim(),
      confidence: comment.hasConfidence() ? comment.confidence : null,
      contextScreen: contextSummary.screen,
      contextMediaAssetId: contextSummary.mediaAssetId,
      chartKind: chart.kind,
      chartChannel: chart.channel,
      chartUnit: chart.unit,
      startedAt: comment.hasStartedAt()
          ? comment.startedAt.toDateTime().toLocal()
          : null,
      createdAt: comment.hasCreatedAt()
          ? comment.createdAt.toDateTime().toLocal()
          : null,
      updatedAt: comment.hasUpdatedAt()
          ? comment.updatedAt.toDateTime().toLocal()
          : null,
      targets: targets,
      placements: placements,
      parentCommentId: idText(comment.parentCommentId),
      replyCount: comment.replyCount,
      deletedAt: comment.hasDeletedAt()
          ? comment.deletedAt.toDateTime().toLocal()
          : null,
      labels: [
        for (final label in comment.labels)
          ScreenCommentLabel(
            labelValueId: idText(label.labelValueId),
            path: [
              for (final segment in label.path)
                if (segment.trim().isNotEmpty) segment.trim(),
            ],
          ),
      ],
    );
  }

  comment_pb.CommentTarget _protoTarget(ScreenCommentTarget target) {
    switch (target.kind) {
      case ScreenCommentTargetKind.timeline:
        return comment_pb.CommentTarget(
          jobId: protoId(target.jobId),
          timeline: comment_pb.TimelineRange(
            startNs: Int64(target.startNs ?? 0),
            endNs: Int64(target.endNs ?? target.startNs ?? 0),
          ),
        );
      case ScreenCommentTargetKind.clipRange:
        final clipRange = comment_pb.ClipRange(
          clipId: protoId(target.clipId),
          timelineStartNs: Int64(target.startNs ?? 0),
          timelineEndNs: Int64(target.endNs ?? target.startNs ?? 0),
        );
        if (target.locator.isNotEmpty) {
          final locator = Struct()..mergeFromProto3Json(target.locator);
          clipRange.locator = locator;
        }
        return comment_pb.CommentTarget(clipRange: clipRange);
      case ScreenCommentTargetKind.clipId:
        return comment_pb.CommentTarget(clipId: protoId(target.clipId));
      case ScreenCommentTargetKind.asset:
        final asset = comment_pb.AssetRange(assetId: protoId(target.assetId));
        if (target.startNs != null) {
          asset.startNs = Int64(target.startNs!);
        }
        if (target.endNs != null) {
          asset.endNs = Int64(target.endNs!);
        }
        if (target.locator.isNotEmpty) {
          asset.locator = Struct()..mergeFromProto3Json(target.locator);
        }
        return comment_pb.CommentTarget(
          jobId: protoId(target.jobId),
          asset: asset,
        );
      case ScreenCommentTargetKind.inspection:
        return comment_pb.CommentTarget(
          jobId: protoId(target.jobId),
          inspection: comment_pb.InspectionRef(
            table: target.inspectionTable,
            rowId: protoId(target.inspectionRowId),
          ),
        );
      case ScreenCommentTargetKind.job:
        return comment_pb.CommentTarget(
          jobId: protoId(target.jobId),
          job: true,
        );
      case ScreenCommentTargetKind.passId:
        return comment_pb.CommentTarget(
          jobId: protoId(target.jobId),
          passId: protoId(target.passId),
        );
      case ScreenCommentTargetKind.commentId:
        return comment_pb.CommentTarget(commentId: protoId(target.commentId));
    }
  }

  ScreenCommentPlacement _domainPlacement(
    comment_pb.CommentPlacement placement,
  ) {
    return ScreenCommentPlacement(
      clipId: idText(placement.clipId),
      trackId: idText(placement.trackId),
      timelineStartNs: placement.timelineStartNs.toInt(),
      timelineEndNs: placement.timelineEndNs.toInt(),
    );
  }

  ScreenCommentTarget _domainTarget(comment_pb.CommentTarget target) {
    final targetId = idText(target.targetId);
    switch (target.whichTarget()) {
      case comment_pb.CommentTarget_Target.timeline:
        return ScreenCommentTarget(
          kind: ScreenCommentTargetKind.timeline,
          targetId: targetId,
          jobId: idText(target.jobId),
          startNs: target.timeline.startNs.toInt(),
          endNs: target.timeline.endNs.toInt(),
        );
      case comment_pb.CommentTarget_Target.clipRange:
        return ScreenCommentTarget(
          kind: ScreenCommentTargetKind.clipRange,
          targetId: targetId,
          jobId: idText(target.jobId),
          clipId: idText(target.clipRange.clipId),
          startNs: target.clipRange.timelineStartNs.toInt(),
          endNs: target.clipRange.timelineEndNs.toInt(),
          locator: _locatorMap(target.clipRange.locator),
        );
      case comment_pb.CommentTarget_Target.clipId:
        return ScreenCommentTarget(
          kind: ScreenCommentTargetKind.clipId,
          targetId: targetId,
          jobId: idText(target.jobId),
          clipId: idText(target.clipId),
        );
      case comment_pb.CommentTarget_Target.asset:
        return ScreenCommentTarget(
          kind: ScreenCommentTargetKind.asset,
          targetId: targetId,
          jobId: idText(target.jobId),
          assetId: idText(target.asset.assetId),
          startNs: target.asset.hasStartNs()
              ? target.asset.startNs.toInt()
              : null,
          endNs: target.asset.hasEndNs() ? target.asset.endNs.toInt() : null,
          locator: _locatorMap(target.asset.locator),
        );
      case comment_pb.CommentTarget_Target.inspection:
        return ScreenCommentTarget(
          kind: ScreenCommentTargetKind.inspection,
          targetId: targetId,
          jobId: idText(target.jobId),
          inspectionTable: target.inspection.table.trim(),
          inspectionRowId: idText(target.inspection.rowId),
        );
      case comment_pb.CommentTarget_Target.job:
        return ScreenCommentTarget(
          kind: ScreenCommentTargetKind.job,
          targetId: targetId,
          jobId: idText(target.jobId),
          jobWhole: target.job,
        );
      case comment_pb.CommentTarget_Target.passId:
        return ScreenCommentTarget(
          kind: ScreenCommentTargetKind.passId,
          targetId: targetId,
          jobId: idText(target.jobId),
          passId: idText(target.passId),
        );
      case comment_pb.CommentTarget_Target.commentId:
        return ScreenCommentTarget(
          kind: ScreenCommentTargetKind.commentId,
          targetId: targetId,
          commentId: idText(target.commentId),
        );
      case comment_pb.CommentTarget_Target.notSet:
        return ScreenCommentTarget(
          kind: ScreenCommentTargetKind.job,
          targetId: targetId,
          jobId: idText(target.jobId),
        );
    }
  }

  ({String jobId, String passId}) _jobPassFromTargets(
    List<ScreenCommentTarget> targets,
  ) {
    var jobId = '';
    var passId = '';
    for (final target in targets) {
      if (target.kind == ScreenCommentTargetKind.passId &&
          target.passId.isNotEmpty) {
        passId = target.passId;
        if (jobId.isEmpty && target.jobId.isNotEmpty) {
          jobId = target.jobId;
        }
        break;
      }
    }
    if (jobId.isEmpty) {
      for (final target in targets) {
        if (target.kind == ScreenCommentTargetKind.job &&
            target.jobId.isNotEmpty) {
          jobId = target.jobId;
          break;
        }
      }
    }
    if (jobId.isEmpty) {
      for (final target in targets) {
        if (target.jobId.isNotEmpty) {
          jobId = target.jobId;
          break;
        }
      }
    }
    return (jobId: jobId, passId: passId);
  }

  Map<String, Object?> _locatorMap(Struct locator) {
    final raw = locator.toProto3Json();
    if (raw is! Map) {
      return const {};
    }
    return Map<String, Object?>.from(raw);
  }

  void _applyListCommentFilters(
    comment_pb.ListCommentsRequest request, {
    List<String> labelValueIds = const [],
    ScreenCommentOrigin? origin,
    String bodyQuery = '',
    String authorQuery = '',
  }) {
    if (labelValueIds.isNotEmpty) {
      request.labelValueIds.addAll([
        for (final id in labelValueIds) protoId(id),
      ]);
    }
    if (origin == ScreenCommentOrigin.manual) {
      request.origin = comment_enum.CommentOrigin.COMMENT_ORIGIN_MANUAL;
    } else if (origin == ScreenCommentOrigin.auto) {
      request.origin = comment_enum.CommentOrigin.COMMENT_ORIGIN_AUTO;
    }
    final body = bodyQuery.trim();
    if (body.isNotEmpty) {
      request.bodyQuery = body;
    }
    final author = authorQuery.trim();
    if (author.isNotEmpty) {
      request.authorQuery = author;
    }
  }

  ScreenCommentOrigin _commentOrigin(comment_enum.CommentOrigin origin) {
    switch (origin) {
      case comment_enum.CommentOrigin.COMMENT_ORIGIN_MANUAL:
        return ScreenCommentOrigin.manual;
      case comment_enum.CommentOrigin.COMMENT_ORIGIN_AUTO:
        return ScreenCommentOrigin.auto;
      case comment_enum.CommentOrigin.COMMENT_ORIGIN_UNSPECIFIED:
      default:
        return ScreenCommentOrigin.unspecified;
    }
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
        return ScreenCommentSttKind.notRun;
    }
    return ScreenCommentSttKind.notRun;
  }

  ScreenCommentSource? _domainSource(comment_pb.CommentSource source) {
    final ScreenCommentSourceKind kind;
    switch (source.kind) {
      case comment_enum.CommentSourceKind.COMMENT_SOURCE_KIND_AUDIO:
        kind = ScreenCommentSourceKind.audio;
      case comment_enum.CommentSourceKind.COMMENT_SOURCE_KIND_VIDEO:
        kind = ScreenCommentSourceKind.video;
      case comment_enum.CommentSourceKind.COMMENT_SOURCE_KIND_STT:
        kind = ScreenCommentSourceKind.stt;
      default:
        return null;
    }
    final hasRun = source.hasRun();
    return ScreenCommentSource(
      kind: kind,
      assetId: idText(source.assetId),
      fromAssetId: idText(source.fromAssetId),
      runId: hasRun ? idText(source.run.runId) : '',
      sttKind: hasRun
          ? _sttKind(source.run.status)
          : ScreenCommentSttKind.notRun,
      errorMessage: hasRun ? source.run.errorMessage.trim() : '',
    );
  }

  /// STT 줄 전체 요약: 처리 중 → 실패 → 취소 → 완료, STT 줄이 없으면 notRun.
  ({ScreenCommentSttKind kind, String message}) _sttSummary(
    List<ScreenCommentSource> sources,
  ) {
    final stts = [
      for (final source in sources)
        if (source.kind == ScreenCommentSourceKind.stt) source,
    ];
    if (stts.isEmpty) {
      return (kind: ScreenCommentSttKind.notRun, message: '');
    }
    for (final kind in const [
      ScreenCommentSttKind.running,
      ScreenCommentSttKind.queued,
      ScreenCommentSttKind.failed,
      ScreenCommentSttKind.canceled,
    ]) {
      for (final stt in stts) {
        if (stt.sttKind == kind) {
          return (kind: kind, message: stt.errorMessage);
        }
      }
    }
    return (kind: ScreenCommentSttKind.succeeded, message: '');
  }

  bool _hasId(String id) => id.isNotEmpty && id != '0';

  String _text(Object? value) => value?.toString().trim() ?? '';
}
