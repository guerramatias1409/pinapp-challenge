import 'package:pinapp_challenge/core/core.dart';
import 'package:pinapp_challenge/domain/domain.dart';

class GetCommentsUseCase implements UseCase<List<CommentEntity>, int> {
  final CommentRepository repository;

  GetCommentsUseCase(this.repository);

  @override
  Future<List<CommentEntity>> call(int postId) {
    return repository.getCommentsForPost(postId);
  }
}
