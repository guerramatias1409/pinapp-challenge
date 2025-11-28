import 'package:pinapp_challenge/core/core.dart';
import 'package:pinapp_challenge/domain/domain.dart';

class UnlikePostUseCase implements UseCase<void, int> {
  final LikedPostsRepository repository;

  UnlikePostUseCase(this.repository);

  @override
  Future<void> call(int postId) {
    return repository.unlikePost(postId);
  }
}
