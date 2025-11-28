import 'package:mobx/mobx.dart';
import 'package:pinapp_challenge/core/core.dart';
import 'package:pinapp_challenge/domain/domain.dart';

part 'mobx_post_list.g.dart';

class PostListStore = PostListStoreBase with _$PostListStore;

class PostListUiConstants {
  static const int pageSize = 10;
}

abstract class PostListStoreBase with Store {
  PostListStoreBase({
    required this.getPostsUseCase,
    required this.getLikedPostsUseCase,
    required this.likePostUseCase,
    required this.unlikePostUseCase,
  });

  final GetPostsUseCase getPostsUseCase;
  final GetLikedPostsUseCase getLikedPostsUseCase;
  final LikePostUseCase likePostUseCase;
  final UnlikePostUseCase unlikePostUseCase;

  @observable
  ObservableList<PostEntity> allPosts = ObservableList<PostEntity>();

  @observable
  String searchQuery = '';

  @observable
  int currentMaxItems = PostListUiConstants.pageSize;

  @observable
  bool isLoading = false;

  @observable
  bool isLoadingMore = false;

  @observable
  String? errorMessage;

  @observable
  ObservableSet<int> likedPostIds = ObservableSet<int>();

  @computed
  List<PostEntity> get filteredPosts {
    final query = searchQuery.trim().toLowerCase();
    if (query.isEmpty) return allPosts.toList();

    return allPosts.where((post) {
      final t = post.title.toLowerCase();
      final b = post.body.toLowerCase();
      return t.contains(query) || b.contains(query);
    }).toList();
  }

  @computed
  List<PostEntity> get visiblePosts {
    final list = filteredPosts;
    if (list.length <= currentMaxItems) return list;
    return list.sublist(0, currentMaxItems);
  }

  @computed
  bool get canLoadMore => filteredPosts.length > currentMaxItems;

  @action
  Future<void> loadInitial() async {
    isLoading = true;
    errorMessage = null;
    try {
      final posts = await getPostsUseCase(const NoParams());
      final liked = await getLikedPostsUseCase(const NoParams());
      allPosts = ObservableList.of(posts);
      likedPostIds = ObservableSet.of(liked);
      currentMaxItems = PostListUiConstants.pageSize;
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
    }
  }

  @action
  void updateSearchQuery(String value) {
    searchQuery = value;
    currentMaxItems = PostListUiConstants.pageSize;
  }

  @action
  Future<void> loadMore() async {
    if (!canLoadMore || isLoadingMore) return;
    isLoadingMore = true;
    await Future.delayed(const Duration(milliseconds: 300));
    currentMaxItems += PostListUiConstants.pageSize;
    isLoadingMore = false;
  }

  @action
  Future<void> toggleLike(PostEntity post) async {
    final alreadyLiked = likedPostIds.contains(post.id);
    if (alreadyLiked) {
      likedPostIds.remove(post.id);
      await unlikePostUseCase(post.id);
    } else {
      likedPostIds.add(post.id);
      await likePostUseCase(post.id);
    }
  }

  bool isPostLiked(int postId) => likedPostIds.contains(postId);
}
