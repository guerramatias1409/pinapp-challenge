import 'package:pinapp_challenge/core/core.dart';
import 'package:pinapp_challenge/domain/domain.dart';

class LikePostUseCase implements UseCase<void, int> {
  final LikedPostsRepository repository;

  LikePostUseCase(this.repository);

  @override
  Future<void> call(int postId) {
    return repository.likePost(postId);
  }
}
