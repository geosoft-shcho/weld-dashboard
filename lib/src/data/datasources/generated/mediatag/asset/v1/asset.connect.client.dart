//
//  Generated code. Do not modify.
//  source: mediatag/asset/v1/asset.proto
//

import "package:connectrpc/connect.dart" as connect;
import "asset.pb.dart" as mediatagassetv1asset;
import "asset.connect.spec.dart" as specs;

extension type AssetServiceClient (connect.Transport _transport) {
  /// 외부 source URL(fileservice://...)에서 서버가 바이트를 가져와 Asset으로 등록한다.
  /// 미구현(UNIMPLEMENTED) — 허용 주소 규칙(SSRF 방지)과 함께 업로드 경로를 설계할 때 만든다.
  Future<mediatagassetv1asset.ImportAssetFromSourceResponse> importAssetFromSource(
    mediatagassetv1asset.ImportAssetFromSourceRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.importAssetFromSource,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Asset 목록(페이지 · kind · 부모 · 작업 필터). 작업의 첨부 목록은 job.job_id로(pass_ids에 패스).
  Future<mediatagassetv1asset.ListAssetsResponse> listAssets(
    mediatagassetv1asset.ListAssetsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.listAssets,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<mediatagassetv1asset.GetAssetResponse> getAsset(
    mediatagassetv1asset.GetAssetRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.getAsset,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 사람이 정하는 칸을 고친다(update_mask: subject, situation, recorded_at, data_type_id, parent_asset_id). 글은 빈 글로 보내면 지운다. 파일 · 종류는 못 고친다.
  /// parent_asset_id: 도구 파생이면 FailedPrecondition, 고리면 InvalidArgument. 정하면 이 Asset과 후손을 부모가 붙은 작업들에 붙인다(해제는 첨부 그대로).
  /// recorded_at(기록 시작 시각 — 틀린 촬영 시각 · timeOrigin 바로잡기): 표준화본도 같은 만큼 옮기고, 그 자료의 자동 배치 클립 중
  /// 사람이 손대지 않은 것(옮기거나 고치거나 라벨 · 설명 · 관계를 붙이지 않은 것)을 지운 뒤 후처리를 다시 걸어 새 시각으로 놓는다
  /// (replace_run_id). 사람이 손댄 클립은 그대로 둔다. 비울 수는 없다.
  Future<mediatagassetv1asset.UpdateAssetResponse> updateAsset(
    mediatagassetv1asset.UpdateAssetRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.updateAsset,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 후처리(파일 처리와, 아직 놓지 않은 첨부의 자동 배치)를 다시 건다. 이미 기다리거나 도는 중이면 새로 걸지 않고 그 실행 번호를 준다.
  /// 재시도는 도구 번호를 찾아 StartRun하지 말고 이것을 쓴다. 진행은 Asset.postprocess 또는 ToolService.GetRun(run_id)로 본다.
  Future<mediatagassetv1asset.RetryPostprocessResponse> retryPostprocess(
    mediatagassetv1asset.RetryPostprocessRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.retryPostprocess,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 행과 저장된 파일을 실제로 지운다(되돌릴 수 없음).
  /// 첨부(job_asset)·파생 부모(다른 Asset의 parent_asset_id)·성적서 원본으로 쓰이는 Asset은 FailedPrecondition.
  Future<mediatagassetv1asset.DeleteAssetResponse> deleteAsset(
    mediatagassetv1asset.DeleteAssetRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.deleteAsset,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 내용(sha256)이 같은 Asset 묶음 목록. 중복은 등록을 막지 않고 여기서 확인해 사람이 정리한다.
  /// 묶음마다 합칠 수 있는지(mergeable)를 서버가 판정한다 — 화면이 같은 조건을 따로 들고 있지 않게.
  /// 기본은 사본마다 기록 시각이 다른 묶음(예시 사본)과 정리한 묶음을 뺀다. 정리한 묶음이라도 그 뒤 새 사본이 들어오면 다시 뜬다.
  Future<mediatagassetv1asset.ListDuplicateAssetsResponse> listDuplicateAssets(
    mediatagassetv1asset.ListDuplicateAssetsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.listDuplicateAssets,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 중복 묶음을 "그대로 둔다"고 기록한다(합치지 않음). 같은 sha256의 결정이 있으면 덮어쓴다.
  /// member_asset_ids가 지금 묶음의 사본과 다르면(그사이 새 사본이 들어왔거나 지워졌으면) FailedPrecondition — 다시 보고 결정한다.
  /// 묶음이 없으면(사본이 하나 이하) NotFound, keep_asset_id가 사본이 아니면 InvalidArgument.
  Future<mediatagassetv1asset.ResolveDuplicateGroupResponse> resolveDuplicateGroup(
    mediatagassetv1asset.ResolveDuplicateGroupRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.resolveDuplicateGroup,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 같은 내용의 사본 여럿을 하나(keep)로 합친다. 첨부·클립·파생·성적서·도구 실행 참조를 keep으로 옮기고 사본 행을 지운다.
  /// 사본의 파일도 지운다(되돌릴 수 없음). dry_run이면 바꾸지 않고 옮겨질 수만 센다.
  /// 합칠 조건(ListDuplicateAssets의 mergeable과 같은 판정)이 안 맞으면 FailedPrecondition, 없는 번호면 NotFound.
  /// 성공하면 묶음의 결정이 MERGED(기준 keep)가 된다 — 같은 내용이 또 들어오면 그 사본만 새로 뜬다.
  Future<mediatagassetv1asset.MergeAssetsResponse> mergeAssets(
    mediatagassetv1asset.MergeAssetsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.mergeAssets,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 화면 업로드(POST /assets, multipart)가 받는 자료 형식. 서버는 파일 내용으로 종류를 정한다 — 확장자는 파일 선택 창에
  /// 쓸 안내 값이다. 표에 없는 파일도 올릴 수 있고(종류 미지정으로 등록만), 실행 파일은 거절한다.
  /// 음성 추출 같은 파생 만들기는 도구다 — ToolService.StartRun(도구 "audio-extract", 대상 = 영상 Asset).
  Future<mediatagassetv1asset.ListUploadFormatsResponse> listUploadFormats(
    mediatagassetv1asset.ListUploadFormatsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.listUploadFormats,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 첨부(job_asset) — "이 작업의 자료인가". Clip으로 놓으면 서버가 자동 첨부하므로, 이 RPC는
  /// 타임라인에 놓지 않고 작업 자료로만 둘 때(PDF 등)와 패스를 고칠 때 쓴다.
  /// 첨부. 이미 첨부돼 있으면 pass_id만 고친다(upsert).
  /// pass_id가 다른 작업의 패스면 InvalidArgument.
  Future<mediatagassetv1asset.AttachAssetResponse> attachAsset(
    mediatagassetv1asset.AttachAssetRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.attachAsset,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Clip이나 매칭된 성적서 세트가 쓰는 첨부면 FailedPrecondition.
  Future<mediatagassetv1asset.DetachAssetResponse> detachAsset(
    mediatagassetv1asset.DetachAssetRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.detachAsset,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 코멘트 = 말(notes · 녹음 · 녹화) + 가리키는 곳(targets, 두 개까지). 설계: tacit docs/설계/코멘트 대상 · 스레드 확장 설계.md
  /// 녹화가 있으면(audio_asset_id) 서버가 음성에 STT를 건다(stt_run_id) — 화면은 기다리지 않고 ListComments의 stt로 상태를 본다.
  /// 글도 녹화도 없이 만들 수 있다(녹화 대기 — 녹화 시작 때 만들고 나중에 붙인다). 답글은 parent_comment_id(대상은 InvalidArgument, 라벨은 받음).
  /// InvalidArgument: 영상만 있음, 녹화가 단 작업의 첨부가 아님, 음성 · 영상 종류가 틀림, 녹화가 있는데 context가 비었거나 모양이 틀림,
  ///   대상 셋 이상 · 같은 대상 두 번 · 대상이 그 작업의 것이 아님, 없는 라벨.
  /// STT를 맡기지 못해도(도구 꺼짐 등) 코멘트는 만들고 stt_run_id가 0이다.
  Future<mediatagassetv1asset.CreateCommentResponse> createComment(
    mediatagassetv1asset.CreateCommentRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.createComment,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// update_mask의 칸만 고친다: notes · targets(통째 바꾸기) · label_value_id · context · author_account_id(권한 comment.author). 마스크가 비면 예전처럼 body만.
  /// 녹화는 고치지 않는다. 답글의 targets는 InvalidArgument(라벨은 받음). 도구가 만든 코멘트(origin AUTO)의 body · notes는 InvalidArgument —
  /// 고칠 수 있는 것은 라벨 · 대상(= 정정), 사람의 말은 답글로.
  Future<mediatagassetv1asset.UpdateCommentResponse> updateComment(
    mediatagassetv1asset.UpdateCommentRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.updateComment,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 코멘트 한 건(답글 · 녹화 대기 · 지운 코멘트도). 없으면 NotFound. placements는 비어 있다(ListComments include_placements로).
  Future<mediatagassetv1asset.GetCommentResponse> getComment(
    mediatagassetv1asset.GetCommentRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.getComment,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 조건(모두 AND): 작업(단 곳 또는 대상의 작업) · 패스 · 대상(에셋 · 클립 · 검사 행) · 답글(comment_id). 조건이 없으면 전체.
  /// 답글이 아닌 원 코멘트만 준다(답글은 comment_id로, 오래된 것 먼저). 원 코멘트는 최신 먼저. 녹화 대기는 include_pending일 때만.
  Future<mediatagassetv1asset.ListCommentsResponse> listComments(
    mediatagassetv1asset.ListCommentsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.listComments,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 코멘트를 지운다. 답글이 있으면 행을 남기고 deleted_at을 채운 뒤 글 · 녹화 연결을 비운다(답글은 그대로). 녹화 에셋은 남는다.
  /// DeleteAsset · DetachAsset은 코멘트가 쓰는 녹화면 FailedPrecondition이다.
  Future<mediatagassetv1asset.DeleteCommentResponse> deleteComment(
    mediatagassetv1asset.DeleteCommentRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AssetService.deleteComment,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
