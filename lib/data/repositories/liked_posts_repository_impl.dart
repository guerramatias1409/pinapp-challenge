import 'package:pinapp_challenge/data/data.dart';
import 'package:pinapp_challenge/domain/domain.dart';

class LikedPostsRepositoryImpl implements LikedPostsRepository {
  final LikedPostsLocalDataSource localDataSource;

  LikedPostsRepositoryImpl(this.localDataSource);

  @override
  Future<Set<int>> getLikedPostIds() {
    return localDataSource.getLikedPostIds();
  }

  @override
  Future<void> likePost(int postId) async {
    final ids = await localDataSource.getLikedPostIds();
    ids.add(postId);
    await localDataSource.saveLikedPostIds(ids);
  }

  @override
  Future<void> unlikePost(int postId) async {
    final ids = await localDataSource.getLikedPostIds();
    ids.remove(postId);
    await localDataSource.saveLikedPostIds(ids);
  }
}
