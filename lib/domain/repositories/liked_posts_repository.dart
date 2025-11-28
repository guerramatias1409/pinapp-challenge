abstract class LikedPostsRepository {
  Future<Set<int>> getLikedPostIds();
  Future<void> likePost(int postId);
  Future<void> unlikePost(int postId);
}
