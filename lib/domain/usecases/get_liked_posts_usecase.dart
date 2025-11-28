import 'package:pinapp_challenge/core/core.dart';
import 'package:pinapp_challenge/domain/domain.dart';

class GetLikedPostsUseCase implements UseCase<Set<int>, NoParams> {
  final LikedPostsRepository repository;

  GetLikedPostsUseCase(this.repository);

  @override
  Future<Set<int>> call(NoParams params) {
    return repository.getLikedPostIds();
  }
}
