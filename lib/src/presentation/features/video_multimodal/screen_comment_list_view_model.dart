import 'package:flutter/foundation.dart';

import '../../../domain/entities/asset_upload.dart';
import '../../../domain/entities/screen_comment.dart';
import '../../../domain/use_cases/create_screen_comment_use_case.dart';
import '../../../domain/use_cases/delete_screen_comment_use_case.dart';
import '../../../domain/use_cases/get_screen_comment_use_case.dart';
import '../../../domain/use_cases/list_screen_comments_use_case.dart';
import '../../../domain/use_cases/update_screen_comment_use_case.dart';

class ScreenCommentListArgs {
  const ScreenCommentListArgs({
    this.jobId = '',
    this.assetId = '',
    this.commentId = '',
    this.listAll = false,
    this.onTimeline = false,
    this.includePlacements = false,
  });

  final String jobId;
  final String assetId;
  final String commentId;
  final bool listAll;
  final bool onTimeline;
  final bool includePlacements;
}

class ScreenCommentListViewModel extends ChangeNotifier {
  ScreenCommentListViewModel({
    GetScreenCommentUseCase? getScreenCommentUseCase,
    required ListScreenCommentsUseCase listScreenCommentsUseCase,
    required CreateScreenCommentUseCase createScreenCommentUseCase,
    required UpdateScreenCommentUseCase updateScreenCommentUseCase,
    required DeleteScreenCommentUseCase deleteScreenCommentUseCase,
    required ScreenCommentListArgs args,
  }) : this._internal(
         getScreenCommentUseCase,
         listScreenCommentsUseCase,
         createScreenCommentUseCase,
         updateScreenCommentUseCase,
         deleteScreenCommentUseCase,
         args,
       );

  ScreenCommentListViewModel._internal(
    this._getScreenCommentUseCase,
    this._listScreenCommentsUseCase,
    this._createScreenCommentUseCase,
    this._updateScreenCommentUseCase,
    this._deleteScreenCommentUseCase,
    ScreenCommentListArgs args,
  ) : jobId = args.jobId,
      assetId = args.assetId,
      commentId = args.commentId,
      listAll = args.listAll,
      onTimeline = args.onTimeline,
      includePlacements = args.includePlacements;

  final GetScreenCommentUseCase? _getScreenCommentUseCase;
  final ListScreenCommentsUseCase _listScreenCommentsUseCase;
  final CreateScreenCommentUseCase _createScreenCommentUseCase;
  final UpdateScreenCommentUseCase _updateScreenCommentUseCase;
  final DeleteScreenCommentUseCase _deleteScreenCommentUseCase;
  final String jobId;
  final String assetId;
  final String commentId;
  final bool listAll;
  final bool onTimeline;
  final bool includePlacements;

  List<ScreenComment> comments = const [];
  final Map<String, List<ScreenComment>> repliesByCommentId = {};
  final Map<String, String> failureByCommentId = {};
  String busyCommentId = '';
  bool isLoading = false;
  bool isLoadingMore = false;
  String _nextPageToken = '';
  int _totalCount = 0;
  ScreenCommentOrigin? _filterOrigin;
  String _filterBodyQuery = '';
  String _filterAuthorQuery = '';
  List<String> _filterLabelValueIds = const [];
  Future<void>? _inFlightLoadComments;
  final Map<String, Future<void>> _inFlightRepliesByCommentId = {};
  bool _isClosed = false;

  int get totalCount => _totalCount > 0 ? _totalCount : comments.length;
  bool get hasMore => _nextPageToken.isNotEmpty;

  Future<void> applyListFilters({
    ScreenCommentOrigin? origin,
    String bodyQuery = '',
    String authorQuery = '',
    List<String> labelValueIds = const [],
  }) {
    _filterOrigin = origin;
    _filterBodyQuery = bodyQuery.trim();
    _filterAuthorQuery = authorQuery.trim();
    _filterLabelValueIds = [
      for (final id in labelValueIds)
        if (id.trim().isNotEmpty) id.trim(),
    ];
    return loadComments();
  }

  Future<void> clearListFilters() {
    _filterOrigin = null;
    _filterBodyQuery = '';
    _filterAuthorQuery = '';
    _filterLabelValueIds = const [];
    return loadComments();
  }

  String failureText(String commentId) => failureByCommentId[commentId] ?? '';

  bool isBusy(String commentId) => busyCommentId == commentId;

  bool hasLoadedReplies(String commentId) =>
      repliesByCommentId.containsKey(commentId);

  List<ScreenComment> repliesFor(String commentId) =>
      repliesByCommentId[commentId] ?? const [];

  /// GetComment RPC로 코멘트 한 건을 조회한다.
  Future<void> loadComment({required String commentId}) async {
    if (_isClosed || commentId.isEmpty) {
      return;
    }
    final useCase = _getScreenCommentUseCase;
    if (useCase == null) {
      return;
    }
    try {
      final comment = await useCase.execute(commentId: commentId);
      comments = comment == null ? const [] : [comment];
    } catch (_) {
      comments = const [];
    }
    if (_isClosed) {
      return;
    }
    notifyListeners();
  }

  Future<void> loadComments() {
    if (_isClosed) {
      return Future.value();
    }
    final inFlight = _inFlightLoadComments;
    if (inFlight != null) {
      return inFlight;
    }
    final future = _runLoadComments();
    _inFlightLoadComments = future;
    future.whenComplete(() {
      if (identical(_inFlightLoadComments, future)) {
        _inFlightLoadComments = null;
      }
    });
    return future;
  }

  Future<void> _runLoadComments() async {
    isLoading = true;
    isLoadingMore = false;
    notifyListeners();
    final loadedParentCommentIds = repliesByCommentId.keys.toList();
    try {
      if (listAll) {
        final page = await _listScreenCommentsUseCase.executePage(
          origin: _filterOrigin,
          bodyQuery: _filterBodyQuery,
          authorQuery: _filterAuthorQuery,
          labelValueIds: _filterLabelValueIds,
        );
        comments = page.items;
        _nextPageToken = page.nextPageToken;
        _totalCount = page.totalCount;
      } else if (commentId.isNotEmpty) {
        comments = await _listScreenCommentsUseCase.execute(
          commentId: commentId,
        );
        _nextPageToken = '';
        _totalCount = comments.length;
      } else if (assetId.isNotEmpty) {
        comments = await _listScreenCommentsUseCase.execute(assetId: assetId);
        _nextPageToken = '';
        _totalCount = comments.length;
      } else if (jobId.isNotEmpty) {
        comments = await _listScreenCommentsUseCase.execute(
          jobId: jobId,
          onTimeline: onTimeline,
          includePlacements: includePlacements,
        );
        _nextPageToken = '';
        _totalCount = comments.length;
      } else {
        comments = const [];
        _nextPageToken = '';
        _totalCount = 0;
      }
      repliesByCommentId.clear();
    } catch (_) {
      comments = const [];
      _nextPageToken = '';
      _totalCount = 0;
      repliesByCommentId.clear();
    } finally {
      isLoading = false;
    }
    if (_isClosed) {
      return;
    }
    notifyListeners();
    // 이미 펼쳐진 카드는 펼침 이벤트가 다시 오지 않아 여기서 답글을 다시 받는다.
    final commentIds = {for (final comment in comments) comment.commentId};
    await Future.wait([
      for (final parentCommentId in loadedParentCommentIds)
        if (commentIds.contains(parentCommentId))
          loadReplies(parentCommentId: parentCommentId, force: true),
    ]);
  }

  Future<void> didScrollNearEnd() async {
    if (_isClosed || !listAll || isLoading || isLoadingMore || !hasMore) {
      return;
    }
    isLoadingMore = true;
    notifyListeners();
    try {
      final page = await _listScreenCommentsUseCase.executePage(
        origin: _filterOrigin,
        bodyQuery: _filterBodyQuery,
        authorQuery: _filterAuthorQuery,
        labelValueIds: _filterLabelValueIds,
        pageToken: _nextPageToken,
      );
      if (_isClosed) {
        return;
      }
      final existingIds = {for (final item in comments) item.commentId};
      comments = [
        ...comments,
        for (final item in page.items)
          if (!existingIds.contains(item.commentId)) item,
      ];
      _nextPageToken = page.nextPageToken;
      if (page.totalCount > 0) {
        _totalCount = page.totalCount;
      }
    } catch (_) {
      // 추가 로드 실패 시 기존 목록을 유지한다.
    } finally {
      isLoadingMore = false;
    }
    if (!_isClosed) {
      notifyListeners();
    }
  }

  /// GetComment RPC로 목록 내 단건만 최신 상태로 갱신한다.
  Future<void> refreshComment({required String commentId}) async {
    if (_isClosed || commentId.isEmpty) {
      return;
    }
    final useCase = _getScreenCommentUseCase;
    if (useCase == null) {
      return;
    }
    try {
      final updated = await useCase.execute(commentId: commentId);
      if (_isClosed || updated == null) {
        return;
      }
      final index = comments.indexWhere((c) => c.commentId == commentId);
      if (index >= 0) {
        comments = [
          ...comments.sublist(0, index),
          updated,
          ...comments.sublist(index + 1),
        ];
        notifyListeners();
      }
    } catch (_) {
      // 단건 갱신 실패 시 기존 목록 상태를 유지한다.
    }
  }

  /// 원 코멘트의 답글 목록을 불러온다.
  /// 이미 캐시되어 있으면 [force]가 true일 때만 다시 요청하고, 동시 중복 요청을 합친다.
  Future<void> loadReplies({
    required String parentCommentId,
    bool force = false,
  }) {
    if (_isClosed || parentCommentId.isEmpty) {
      return Future.value();
    }
    if (!force && repliesByCommentId.containsKey(parentCommentId)) {
      return Future.value();
    }
    final inFlight = _inFlightRepliesByCommentId[parentCommentId];
    if (inFlight != null) {
      return inFlight;
    }
    final future = _runLoadReplies(parentCommentId);
    _inFlightRepliesByCommentId[parentCommentId] = future;
    future.whenComplete(() {
      if (identical(_inFlightRepliesByCommentId[parentCommentId], future)) {
        _inFlightRepliesByCommentId.remove(parentCommentId);
      }
    });
    return future;
  }

  Future<void> _runLoadReplies(String parentCommentId) async {
    try {
      final replies = await _listScreenCommentsUseCase.execute(
        commentId: parentCommentId,
      );
      repliesByCommentId[parentCommentId] = replies;
    } catch (_) {
      repliesByCommentId[parentCommentId] = const [];
    }
    if (!_isClosed) {
      notifyListeners();
    }
  }

  Future<void> createReply({
    required String parentCommentId,
    required String body,
    List<String> labelValueIds = const [],
    String authorAccountId = '',
  }) async {
    final trimmed = body.trim();
    if (_isClosed || parentCommentId.isEmpty || trimmed.isEmpty) {
      return;
    }
    if (isBusy(parentCommentId)) {
      return;
    }
    busyCommentId = parentCommentId;
    notifyListeners();
    try {
      await _createScreenCommentUseCase.execute(
        body: trimmed,
        parentCommentId: parentCommentId,
        labelValueIds: labelValueIds,
        authorAccountId: authorAccountId,
      );
      failureByCommentId.remove(parentCommentId);
      await loadReplies(parentCommentId: parentCommentId, force: true);
      await refreshComment(commentId: parentCommentId);
    } on AssetUploadException {
      failureByCommentId[parentCommentId] = '답글을 남기지 못했습니다.';
    } catch (_) {
      failureByCommentId[parentCommentId] = '답글을 남기지 못했습니다.';
    } finally {
      if (busyCommentId == parentCommentId) {
        busyCommentId = '';
      }
      if (!_isClosed) {
        notifyListeners();
      }
    }
  }

  Future<String?> updateLabel({
    required String commentId,
    required String labelValueId,
  }) async {
    if (_isClosed || isBusy(commentId)) {
      return null;
    }
    final index = comments.indexWhere((c) => c.commentId == commentId);
    final current = index >= 0 ? comments[index].labelValueIds : <String>[];
    busyCommentId = commentId;
    notifyListeners();
    try {
      final updated = await _updateScreenCommentUseCase.execute(
        commentId: commentId,
        labelValueIds: replacePrimaryLabelValueId(current, labelValueId),
        updateMask: const ['label_value_ids'],
      );
      failureByCommentId.remove(commentId);
      final index = comments.indexWhere((c) => c.commentId == commentId);
      if (index >= 0) {
        comments = [
          ...comments.sublist(0, index),
          updated,
          ...comments.sublist(index + 1),
        ];
      }
      return null;
    } on AssetUploadException catch (error) {
      final message = error.message.trim().isEmpty
          ? '라벨을 고치지 못했습니다.'
          : error.message.trim();
      failureByCommentId[commentId] = message;
      return message;
    } catch (_) {
      const message = '라벨을 고치지 못했습니다.';
      failureByCommentId[commentId] = message;
      return message;
    } finally {
      if (busyCommentId == commentId) {
        busyCommentId = '';
      }
      if (!_isClosed) {
        notifyListeners();
      }
    }
  }

  Future<String?> updateBody({
    required String commentId,
    required String body,
    String parentCommentId = '',
    List<String>? labelValueIds,
    String? authorAccountId,
    bool isAutoOrigin = false,
    bool isSttInProgress = false,
  }) async {
    if (_isClosed || isBusy(commentId)) {
      return null;
    }
    busyCommentId = commentId;
    notifyListeners();
    try {
      final isBodyLocked = isAutoOrigin || isSttInProgress;
      final mask = <String>[
        if (!isBodyLocked) 'body',
        if (labelValueIds != null) 'label_value_ids',
        if (authorAccountId != null) 'author_account_id',
      ];
      final updated = await _updateScreenCommentUseCase.execute(
        commentId: commentId,
        body: isBodyLocked ? null : body,
        labelValueIds: labelValueIds,
        authorAccountId: authorAccountId,
        isAutoOrigin: isAutoOrigin,
        updateMask: mask,
      );
      failureByCommentId.remove(commentId);
      if (parentCommentId.isNotEmpty) {
        await loadReplies(parentCommentId: parentCommentId, force: true);
      } else {
        final index = comments.indexWhere((c) => c.commentId == commentId);
        if (index >= 0) {
          comments = [
            ...comments.sublist(0, index),
            updated,
            ...comments.sublist(index + 1),
          ];
        } else {
          await loadComments();
        }
      }
      return null;
    } on AssetUploadException catch (error) {
      final message = error.message.trim().isEmpty
          ? '글을 고치지 못했습니다.'
          : error.message.trim();
      failureByCommentId[commentId] = message;
      return message;
    } catch (_) {
      const message = '글을 고치지 못했습니다.';
      failureByCommentId[commentId] = message;
      return message;
    } finally {
      if (busyCommentId == commentId) {
        busyCommentId = '';
      }
      if (!_isClosed) {
        notifyListeners();
      }
    }
  }

  Future<void> deleteComment({
    required String commentId,
    String parentCommentId = '',
  }) async {
    if (_isClosed || isBusy(commentId)) {
      return;
    }
    busyCommentId = commentId;
    notifyListeners();
    try {
      await _deleteScreenCommentUseCase.execute(commentId: commentId);
      failureByCommentId.remove(commentId);
      if (parentCommentId.isNotEmpty) {
        await loadReplies(parentCommentId: parentCommentId, force: true);
        await refreshComment(commentId: parentCommentId);
      } else if (!listAll &&
          jobId.isEmpty &&
          assetId.isEmpty &&
          this.commentId.isNotEmpty &&
          _getScreenCommentUseCase != null) {
        await loadComment(commentId: this.commentId);
      } else {
        await loadComments();
      }
    } on AssetUploadException {
      failureByCommentId[commentId] = '코멘트를 지우지 못했습니다.';
    } catch (_) {
      failureByCommentId[commentId] = '코멘트를 지우지 못했습니다.';
    } finally {
      if (busyCommentId == commentId) {
        busyCommentId = '';
      }
      if (!_isClosed) {
        notifyListeners();
      }
    }
  }

  /// 여러 코멘트를 지운 뒤 목록은 마지막에 한 번만 다시 불러온다.
  Future<void> deleteComments({required List<String> commentIds}) async {
    if (_isClosed || commentIds.isEmpty) {
      return;
    }
    var didDeleteAny = false;
    for (final id in commentIds) {
      if (_isClosed || id.isEmpty) {
        continue;
      }
      busyCommentId = id;
      notifyListeners();
      try {
        await _deleteScreenCommentUseCase.execute(commentId: id);
        failureByCommentId.remove(id);
        didDeleteAny = true;
      } on AssetUploadException {
        failureByCommentId[id] = '코멘트를 지우지 못했습니다.';
      } catch (_) {
        failureByCommentId[id] = '코멘트를 지우지 못했습니다.';
      } finally {
        if (busyCommentId == id) {
          busyCommentId = '';
        }
      }
    }
    if (didDeleteAny && !_isClosed) {
      await loadComments();
    } else if (!_isClosed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isClosed = true;
    super.dispose();
  }
}
