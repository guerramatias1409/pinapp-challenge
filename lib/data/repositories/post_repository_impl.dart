import 'package:pinapp_challenge/data/data.dart';
import 'package:pinapp_challenge/domain/domain.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource remoteDataSource;

  PostRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<PostEntity>> getPosts() {
    return remoteDataSource.getPosts();
  }
}
