import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pinapp_challenge/domain/domain.dart';

class MockCommentsRepository extends Mock implements CommentRepository {}

void main() {
  late MockCommentsRepository mockCommentsRepository;
  late GetCommentsUseCase getCommentsUseCase;

  setUp(() {
    mockCommentsRepository = MockCommentsRepository();
    getCommentsUseCase = GetCommentsUseCase(mockCommentsRepository);
  });

  const postId = 1;

  final comments = [
    CommentEntity(
      postId: postId,
      id: 1,
      name: 'Juan',
      email: 'juan@test.com',
      body: 'Comentario 1',
    ),
    CommentEntity(
      postId: postId,
      id: 2,
      name: 'Carlos',
      email: 'carlos@test.com',
      body: 'Comentario 2',
    ),
  ];

  test('debe devolver lista de comentarios para un postId', () async {
    // arrange
    when(() => mockCommentsRepository.getCommentsForPost(postId)).thenAnswer((_) async => comments);

    // act
    final result = await getCommentsUseCase(postId);

    // assert
    expect(result, comments);
    verify(() => mockCommentsRepository.getCommentsForPost(postId)).called(1);
    verifyNoMoreInteractions(mockCommentsRepository);
  });

  test('debe propagar la excepción si el repositorio falla', () async {
    // arrange
    when(
      () => mockCommentsRepository.getCommentsForPost(postId),
    ).thenThrow(Exception('Error de red'));

    // act
    expect(() => getCommentsUseCase(postId), throwsA(isA<Exception>()));

    // assert
    verify(() => mockCommentsRepository.getCommentsForPost(postId)).called(1);
  });
}
