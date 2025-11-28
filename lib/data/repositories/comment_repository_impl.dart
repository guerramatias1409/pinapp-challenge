import 'package:pinapp_challenge/data/data.dart';
import 'package:pinapp_challenge/domain/domain.dart';

class CommentRepositoryImpl implements CommentRepository {
  final CommentRemoteDataSource remoteDataSource;

  CommentRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<CommentEntity>> getCommentsForPost(int postId) {
    return remoteDataSource.getCommentsForPost(postId);
  }
}
