import 'package:pinapp_challenge/domain/domain.dart';

abstract class CommentRepository {
  Future<List<CommentEntity>> getCommentsForPost(int postId);
}
