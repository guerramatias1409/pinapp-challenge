// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mobx_post_detail.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PostDetailStore on PostDetailStoreBase, Store {
  late final _$commentsAtom = Atom(
    name: 'PostDetailStoreBase.comments',
    context: context,
  );

  @override
  ObservableList<CommentEntity> get comments {
    _$commentsAtom.reportRead();
    return super.comments;
  }

  @override
  set comments(ObservableList<CommentEntity> value) {
    _$commentsAtom.reportWrite(value, super.comments, () {
      super.comments = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: 'PostDetailStoreBase.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$errorMessageAtom = Atom(
    name: 'PostDetailStoreBase.errorMessage',
    context: context,
  );

  @override
  String? get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String? value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  late final _$isLikedAtom = Atom(
    name: 'PostDetailStoreBase.isLiked',
    context: context,
  );

  @override
  bool get isLiked {
    _$isLikedAtom.reportRead();
    return super.isLiked;
  }

  @override
  set isLiked(bool value) {
    _$isLikedAtom.reportWrite(value, super.isLiked, () {
      super.isLiked = value;
    });
  }

  late final _$initAsyncAction = AsyncAction(
    'PostDetailStoreBase.init',
    context: context,
  );

  @override
  Future<void> init(PostEntity selectedPost) {
    return _$initAsyncAction.run(() => super.init(selectedPost));
  }

  late final _$_loadInitialLikeStateAsyncAction = AsyncAction(
    'PostDetailStoreBase._loadInitialLikeState',
    context: context,
  );

  @override
  Future<void> _loadInitialLikeState() {
    return _$_loadInitialLikeStateAsyncAction.run(
      () => super._loadInitialLikeState(),
    );
  }

  late final _$loadCommentsAsyncAction = AsyncAction(
    'PostDetailStoreBase.loadComments',
    context: context,
  );

  @override
  Future<void> loadComments() {
    return _$loadCommentsAsyncAction.run(() => super.loadComments());
  }

  late final _$toggleLikeAsyncAction = AsyncAction(
    'PostDetailStoreBase.toggleLike',
    context: context,
  );

  @override
  Future<void> toggleLike() {
    return _$toggleLikeAsyncAction.run(() => super.toggleLike());
  }

  @override
  String toString() {
    return '''
comments: ${comments},
isLoading: ${isLoading},
errorMessage: ${errorMessage},
isLiked: ${isLiked}
    ''';
  }
}
