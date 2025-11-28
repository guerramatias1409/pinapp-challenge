import 'package:mobx/mobx.dart';
import 'package:pinapp_challenge/core/core.dart';
import 'package:pinapp_challenge/domain/domain.dart';

part 'mobx_post_detail.g.dart';

class PostDetailStore = PostDetailStoreBase with _$PostDetailStore;

abstract class PostDetailStoreBase with Store {
  PostDetailStoreBase({
    required this.getCommentsUseCase,
    required this.getLikedPostsUseCase,
    required this.likePostUseCase,
    required this.unlikePostUseCase,
  });

  final GetCommentsUseCase getCommentsUseCase;
  final GetLikedPostsUseCase getLikedPostsUseCase;
  final LikePostUseCase likePostUseCase;
  final UnlikePostUseCase unlikePostUseCase;

  late PostEntity _post;
  PostEntity get post => _post;

  @observable
  ObservableList<CommentEntity> comments = ObservableList<CommentEntity>();

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @observable
  bool isLiked = false;

  @action
  Future<void> init(PostEntity selectedPost) async {
    _post = selectedPost;
    await _loadInitialLikeState();
    await loadComments();
  }

  @action
  Future<void> _loadInitialLikeState() async {
    final liked = await getLikedPostsUseCase(const NoParams());
    isLiked = liked.contains(post.id);
  }

  @action
  Future<void> loadComments() async {
    isLoading = true;
    errorMessage = null;
    try {
      final result = await getCommentsUseCase(post.id);
      comments = ObservableList.of(result);
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> toggleLike() async {
    if (isLiked) {
      isLiked = false;
      await unlikePostUseCase(post.id);
    } else {
      isLiked = true;
      await likePostUseCase(post.id);
    }
  }
}
