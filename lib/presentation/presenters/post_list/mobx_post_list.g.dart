// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mobx_post_list.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PostListStore on PostListStoreBase, Store {
  Computed<List<PostEntity>>? _$filteredPostsComputed;

  @override
  List<PostEntity> get filteredPosts =>
      (_$filteredPostsComputed ??= Computed<List<PostEntity>>(
            () => super.filteredPosts,
            name: 'PostListStoreBase.filteredPosts',
          ))
          .value;
  Computed<List<PostEntity>>? _$visiblePostsComputed;

  @override
  List<PostEntity> get visiblePosts =>
      (_$visiblePostsComputed ??= Computed<List<PostEntity>>(
            () => super.visiblePosts,
            name: 'PostListStoreBase.visiblePosts',
          ))
          .value;
  Computed<bool>? _$canLoadMoreComputed;

  @override
  bool get canLoadMore =>
      (_$canLoadMoreComputed ??= Computed<bool>(
            () => super.canLoadMore,
            name: 'PostListStoreBase.canLoadMore',
          ))
          .value;

  late final _$allPostsAtom = Atom(
    name: 'PostListStoreBase.allPosts',
    context: context,
  );

  @override
  ObservableList<PostEntity> get allPosts {
    _$allPostsAtom.reportRead();
    return super.allPosts;
  }

  @override
  set allPosts(ObservableList<PostEntity> value) {
    _$allPostsAtom.reportWrite(value, super.allPosts, () {
      super.allPosts = value;
    });
  }

  late final _$searchQueryAtom = Atom(
    name: 'PostListStoreBase.searchQuery',
    context: context,
  );

  @override
  String get searchQuery {
    _$searchQueryAtom.reportRead();
    return super.searchQuery;
  }

  @override
  set searchQuery(String value) {
    _$searchQueryAtom.reportWrite(value, super.searchQuery, () {
      super.searchQuery = value;
    });
  }

  late final _$currentMaxItemsAtom = Atom(
    name: 'PostListStoreBase.currentMaxItems',
    context: context,
  );

  @override
  int get currentMaxItems {
    _$currentMaxItemsAtom.reportRead();
    return super.currentMaxItems;
  }

  @override
  set currentMaxItems(int value) {
    _$currentMaxItemsAtom.reportWrite(value, super.currentMaxItems, () {
      super.currentMaxItems = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: 'PostListStoreBase.isLoading',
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

  late final _$isLoadingMoreAtom = Atom(
    name: 'PostListStoreBase.isLoadingMore',
    context: context,
  );

  @override
  bool get isLoadingMore {
    _$isLoadingMoreAtom.reportRead();
    return super.isLoadingMore;
  }

  @override
  set isLoadingMore(bool value) {
    _$isLoadingMoreAtom.reportWrite(value, super.isLoadingMore, () {
      super.isLoadingMore = value;
    });
  }

  late final _$errorMessageAtom = Atom(
    name: 'PostListStoreBase.errorMessage',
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

  late final _$likedPostIdsAtom = Atom(
    name: 'PostListStoreBase.likedPostIds',
    context: context,
  );

  @override
  ObservableSet<int> get likedPostIds {
    _$likedPostIdsAtom.reportRead();
    return super.likedPostIds;
  }

  @override
  set likedPostIds(ObservableSet<int> value) {
    _$likedPostIdsAtom.reportWrite(value, super.likedPostIds, () {
      super.likedPostIds = value;
    });
  }

  late final _$loadInitialAsyncAction = AsyncAction(
    'PostListStoreBase.loadInitial',
    context: context,
  );

  @override
  Future<void> loadInitial() {
    return _$loadInitialAsyncAction.run(() => super.loadInitial());
  }

  late final _$loadMoreAsyncAction = AsyncAction(
    'PostListStoreBase.loadMore',
    context: context,
  );

  @override
  Future<void> loadMore() {
    return _$loadMoreAsyncAction.run(() => super.loadMore());
  }

  late final _$toggleLikeAsyncAction = AsyncAction(
    'PostListStoreBase.toggleLike',
    context: context,
  );

  @override
  Future<void> toggleLike(PostEntity post) {
    return _$toggleLikeAsyncAction.run(() => super.toggleLike(post));
  }

  late final _$PostListStoreBaseActionController = ActionController(
    name: 'PostListStoreBase',
    context: context,
  );

  @override
  void updateSearchQuery(String value) {
    final _$actionInfo = _$PostListStoreBaseActionController.startAction(
      name: 'PostListStoreBase.updateSearchQuery',
    );
    try {
      return super.updateSearchQuery(value);
    } finally {
      _$PostListStoreBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
allPosts: ${allPosts},
searchQuery: ${searchQuery},
currentMaxItems: ${currentMaxItems},
isLoading: ${isLoading},
isLoadingMore: ${isLoadingMore},
errorMessage: ${errorMessage},
likedPostIds: ${likedPostIds},
filteredPosts: ${filteredPosts},
visiblePosts: ${visiblePosts},
canLoadMore: ${canLoadMore}
    ''';
  }
}
