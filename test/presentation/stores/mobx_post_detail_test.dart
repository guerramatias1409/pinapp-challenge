import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pinapp_challenge/core/usecase/usecase.dart';
import 'package:pinapp_challenge/domain/domain.dart';
import 'package:pinapp_challenge/presentation/presenters/post_detail/mobx_post_detail.dart';

class MockGetCommentsUseCase extends Mock implements GetCommentsUseCase {}

class MockGetLikedPostsUseCase extends Mock implements GetLikedPostsUseCase {}

class MockLikePostUseCase extends Mock implements LikePostUseCase {}

class MockUnlikePostUseCase extends Mock implements UnlikePostUseCase {}

void main() {
  late MockGetCommentsUseCase mockGetCommentsUseCase;
  late MockGetLikedPostsUseCase mockGetLikedPostsUseCase;
  late MockLikePostUseCase mockLikePostUseCase;
  late MockUnlikePostUseCase mockUnlikePostUseCase;
  late PostDetailStore store;

  const postId = 1;

  final post = PostEntity(
    userId: 1,
    id: postId,
    title: 'Título de prueba',
    body: 'Contenido de prueba',
  );

  final comments = <CommentEntity>[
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

  setUp(() {
    mockGetCommentsUseCase = MockGetCommentsUseCase();
    mockGetLikedPostsUseCase = MockGetLikedPostsUseCase();
    mockLikePostUseCase = MockLikePostUseCase();
    mockUnlikePostUseCase = MockUnlikePostUseCase();

    store = PostDetailStore(
      getCommentsUseCase: mockGetCommentsUseCase,
      getLikedPostsUseCase: mockGetLikedPostsUseCase,
      likePostUseCase: mockLikePostUseCase,
      unlikePostUseCase: mockUnlikePostUseCase,
    );
  });

  group('init', () {
    test('debe inicializar el post, cargar like inicial y comentarios', () async {
      // arrange
      when(
        () => mockGetLikedPostsUseCase(const NoParams()),
      ).thenAnswer((_) async => {postId, 3, 5});
      when(() => mockGetCommentsUseCase(postId)).thenAnswer((_) async => comments);

      // act
      await store.init(post);

      // assert
      expect(store.post, post);
      expect(store.isLiked, true);
      expect(store.isLoading, false);
      expect(store.errorMessage, isNull);
      expect(store.comments.length, comments.length);
      expect(store.comments.first.body, comments.first.body);

      verify(() => mockGetLikedPostsUseCase(const NoParams())).called(1);
      verify(() => mockGetCommentsUseCase(postId)).called(1);
    });

    test('debe inicializar con isLiked = false si el post no está en likes', () async {
      // arrange
      when(() => mockGetLikedPostsUseCase(const NoParams())).thenAnswer((_) async => {2, 4, 6});
      when(() => mockGetCommentsUseCase(postId)).thenAnswer((_) async => comments);

      // act
      await store.init(post);

      // assert
      expect(store.post, post);
      expect(store.isLiked, false);
      expect(store.comments.length, comments.length);
    });
  });

  group('loadComments', () {
    test('debe cargar comentarios correctamente', () async {
      // arrange
      when(() => mockGetLikedPostsUseCase(const NoParams())).thenAnswer((_) async => <int>{});
      when(() => mockGetCommentsUseCase(postId)).thenAnswer((_) async => comments);

      await store.init(post);
      expect(store.comments.length, comments.length);

      // cambiamos el mock para simular recarga
      final newComments = <CommentEntity>[
        CommentEntity(
          postId: postId,
          id: 3,
          name: 'Otro',
          email: 'otro@test.com',
          body: 'Nuevo comentario',
        ),
      ];
      when(() => mockGetCommentsUseCase(postId)).thenAnswer((_) async => newComments);

      // act
      await store.loadComments();

      // assert
      expect(store.isLoading, false);
      expect(store.errorMessage, isNull);
      expect(store.comments.length, newComments.length);
      expect(store.comments.first.body, newComments.first.body);
      verify(() => mockGetCommentsUseCase(postId)).called(2); // init + loadComments
    });

    test('debe setear errorMessage y dejar comments vacíos si falla', () async {
      // arrange
      when(() => mockGetLikedPostsUseCase(const NoParams())).thenAnswer((_) async => <int>{});
      when(
        () => mockGetCommentsUseCase(postId),
      ).thenThrow(Exception('error al obtener comentarios'));

      // act
      await store.init(post);

      // assert
      expect(store.isLoading, false);
      expect(store.comments, isEmpty);
      expect(store.errorMessage, isNotNull);
    });
  });

  group('toggleLike', () {
    test('debe dar like cuando estaba sin like', () async {
      // arrange: sin likes iniciales
      when(() => mockGetLikedPostsUseCase(const NoParams())).thenAnswer((_) async => <int>{});
      when(() => mockGetCommentsUseCase(postId)).thenAnswer((_) async => comments);
      when(() => mockLikePostUseCase(postId)).thenAnswer((_) async {});

      await store.init(post);
      expect(store.isLiked, false);

      // act
      await store.toggleLike();

      // assert
      expect(store.isLiked, true);
      verify(() => mockLikePostUseCase(postId)).called(1);
      verifyNever(() => mockUnlikePostUseCase(postId));
    });

    test('debe quitar like cuando ya estaba likeado', () async {
      // arrange: ya likeado inicialmente
      when(() => mockGetLikedPostsUseCase(const NoParams())).thenAnswer((_) async => {postId});
      when(() => mockGetCommentsUseCase(postId)).thenAnswer((_) async => comments);
      when(() => mockUnlikePostUseCase(postId)).thenAnswer((_) async {});

      await store.init(post);
      expect(store.isLiked, true);

      // act
      await store.toggleLike();

      // assert
      expect(store.isLiked, false);
      verify(() => mockUnlikePostUseCase(postId)).called(1);
      verifyNever(() => mockLikePostUseCase(postId));
    });
  });
}
