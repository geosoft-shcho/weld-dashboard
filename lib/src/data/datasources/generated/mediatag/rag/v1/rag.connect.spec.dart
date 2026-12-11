//
//  Generated code. Do not modify.
//  source: mediatag/rag/v1/rag.proto
//

import "package:connectrpc/connect.dart" as connect;
import "rag.pb.dart" as mediatagragv1rag;

/// RagService — STT TEXT segment 검색 + LLM 답변.
/// Connect URL: {mediatag}/mediatag.rag.v1.RagService/{Method}
/// REST 매핑 (welding-pose):
///   AskQuestion       -> POST /api/v1/rag/ask
///   GetSessionHistory -> GET  /api/v1/rag/sessions/{sessionId}/messages
///   IndexProject      -> POST /api/v1/rag/index
///   DeleteProject     -> DELETE /api/v1/rag/projects/{projectId}
///   GetIndexStats     -> GET /api/v1/rag/stats
abstract final class RagService {
  /// Fully-qualified name of the RagService service.
  static const name = 'mediatag.rag.v1.RagService';

  /// 프로젝트 TEXT layer에서 관련 구간 검색 후 LLM 답변 + citations 반환.
  /// session_id 생략 시 새 세션 생성. 동일 session_id로 후속 질문 시 LLM 컨텍스트 유지.
  static const askQuestion = connect.Spec(
    '/$name/AskQuestion',
    connect.StreamType.unary,
    mediatagragv1rag.AskQuestionRequest.new,
    mediatagragv1rag.AskQuestionResponse.new,
  );

  /// 세션 대화 기록 조회. 프론트가 화면에 지난 질문·답변을 렌더링할 때 사용.
  static const getSessionHistory = connect.Spec(
    '/$name/GetSessionHistory',
    connect.StreamType.unary,
    mediatagragv1rag.GetSessionHistoryRequest.new,
    mediatagragv1rag.GetSessionHistoryResponse.new,
  );

  /// TEXT layer를 Redis 벡터 인덱스에 upsert. watcher 자동 인덱싱 외 수동/재빌드용.
  /// rebuild=true 는 EMBED_MODEL(차원) 변경 후 전체 재인덱싱에만 사용.
  static const indexProject = connect.Spec(
    '/$name/IndexProject',
    connect.StreamType.unary,
    mediatagragv1rag.IndexProjectRequest.new,
    mediatagragv1rag.IndexProjectResponse.new,
  );

  /// tacit-tag 프로젝트 삭제 시 Redis rag_chunks + weld_segments 정리.
  static const deleteProject = connect.Spec(
    '/$name/DeleteProject',
    connect.StreamType.unary,
    mediatagragv1rag.DeleteProjectRequest.new,
    mediatagragv1rag.DeleteProjectResponse.new,
  );

  /// Redis 메모리·인덱스 문서 수·프로젝트당 청크 수.
  static const getIndexStats = connect.Spec(
    '/$name/GetIndexStats',
    connect.StreamType.unary,
    mediatagragv1rag.GetIndexStatsRequest.new,
    mediatagragv1rag.GetIndexStatsResponse.new,
  );
}
