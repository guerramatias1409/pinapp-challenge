import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pinapp_challenge/core/core.dart';
import 'package:pinapp_challenge/domain/domain.dart';

class MockPostRepository extends Mock implements PostRepository {}

void main() {
  late MockPostRepository repository;
  late GetPostsUseCase useCase;

  setUp(() {
    repository = MockPostRepository();
    useCase = GetPostsUseCase(repository);
  });

  test('debe obtener lista de posts desde el repositorio', () async {
    final posts = [const PostEntity(userId: 1, id: 1, title: 'Titulo', body: 'Contenido')];

    when(() => repository.getPosts()).thenAnswer((_) async => posts);

    final result = await useCase(const NoParams());

    expect(result, posts);
    verify(() => repository.getPosts()).called(1);
    verifyNoMoreInteractions(repository);
  });
}
