//
//  Generated code. Do not modify.
//  source: mediatag/rag/v1/rag.proto
//

import "package:connectrpc/connect.dart" as connect;
import "rag.pb.dart" as mediatagragv1rag;
import "rag.connect.spec.dart" as specs;

/// RagService — STT TEXT segment 검색 + LLM 답변.
/// Connect URL: {mediatag}/mediatag.rag.v1.RagService/{Method}
/// REST 매핑 (welding-pose):
///   AskQuestion       -> POST /api/v1/rag/ask
///   GetSessionHistory -> GET  /api/v1/rag/sessions/{sessionId}/messages
///   IndexProject      -> POST /api/v1/rag/index
///   DeleteProject     -> DELETE /api/v1/rag/projects/{projectId}
///   GetIndexStats     -> GET /api/v1/rag/stats
extension type RagServiceClient (connect.Transport _transport) {
  /// 프로젝트 TEXT layer에서 관련 구간 검색 후 LLM 답변 + citations 반환.
  /// session_id 생략 시 새 세션 생성. 동일 session_id로 후속 질문 시 LLM 컨텍스트 유지.
  Future<mediatagragv1rag.AskQuestionResponse> askQuestion(
    mediatagragv1rag.AskQuestionRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.RagService.askQuestion,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 세션 대화 기록 조회. 프론트가 화면에 지난 질문·답변을 렌더링할 때 사용.
  Future<mediatagragv1rag.GetSessionHistoryResponse> getSessionHistory(
    mediatagragv1rag.GetSessionHistoryRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.RagService.getSessionHistory,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// TEXT layer를 Redis 벡터 인덱스에 upsert. watcher 자동 인덱싱 외 수동/재빌드용.
  /// rebuild=true 는 EMBED_MODEL(차원) 변경 후 전체 재인덱싱에만 사용.
  Future<mediatagragv1rag.IndexProjectResponse> indexProject(
    mediatagragv1rag.IndexProjectRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.RagService.indexProject,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// tacit-tag 프로젝트 삭제 시 Redis rag_chunks + weld_segments 정리.
  Future<mediatagragv1rag.DeleteProjectResponse> deleteProject(
    mediatagragv1rag.DeleteProjectRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.RagService.deleteProject,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Redis 메모리·인덱스 문서 수·프로젝트당 청크 수.
  Future<mediatagragv1rag.GetIndexStatsResponse> getIndexStats(
    mediatagragv1rag.GetIndexStatsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.RagService.getIndexStats,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
