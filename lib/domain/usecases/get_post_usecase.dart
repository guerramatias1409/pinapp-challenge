import 'package:pinapp_challenge/core/core.dart';
import 'package:pinapp_challenge/domain/domain.dart';

class GetPostsUseCase implements UseCase<List<PostEntity>, NoParams> {
  final PostRepository repository;

  GetPostsUseCase(this.repository);

  @override
  Future<List<PostEntity>> call(NoParams params) {
    return repository.getPosts();
  }
}
