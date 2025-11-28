import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pinapp_challenge/core/core.dart';
import 'package:pinapp_challenge/domain/domain.dart';
import 'package:pinapp_challenge/presentation/presenters/post_list/mobx_post_list.dart';

class MockGetPostsUseCase extends Mock implements GetPostsUseCase {}

class MockGetLikedPostsUseCase extends Mock implements GetLikedPostsUseCase {}

class MockLikePostUseCase extends Mock implements LikePostUseCase {}

class MockUnlikePostUseCase extends Mock implements UnlikePostUseCase {}

void main() {
  late MockGetPostsUseCase getPosts;
  late MockGetLikedPostsUseCase getLiked;
  late MockLikePostUseCase likePost;
  late MockUnlikePostUseCase unlikePost;
  late PostListStore store;

  setUp(() {
    getPosts = MockGetPostsUseCase();
    getLiked = MockGetLikedPostsUseCase();
    likePost = MockLikePostUseCase();
    unlikePost = MockUnlikePostUseCase();

    store = PostListStore(
      getPostsUseCase: getPosts,
      getLikedPostsUseCase: getLiked,
      likePostUseCase: likePost,
      unlikePostUseCase: unlikePost,
    );
  });

  test('carga de posts y likes iniciales', () async {
    final posts = List.generate(
      15,
      (i) => PostEntity(userId: 1, id: i, title: 'Post $i', body: 'Contenido $i'),
    );

    when(() => getPosts.call(const NoParams())).thenAnswer((_) async => posts);
    when(() => getLiked.call(const NoParams())).thenAnswer((_) async => {1, 3});

    await store.loadInitial();

    expect(store.allPosts.length, 15);
    expect(store.visiblePosts.length, PostListUiConstants.pageSize);
    expect(store.isPostLiked(1), true);
    expect(store.isPostLiked(2), false);
  });

  test('filtrado de búsqueda', () async {
    final posts = [
      const PostEntity(userId: 1, id: 1, title: 'Hola mundo', body: 'Test'),
      const PostEntity(userId: 1, id: 2, title: 'Otro', body: 'Mundo texto'),
    ];

    when(() => getPosts.call(const NoParams())).thenAnswer((_) async => posts);
    when(() => getLiked.call(const NoParams())).thenAnswer((_) async => <int>{});

    await store.loadInitial();
    expect(store.filteredPosts.length, 2);

    store.updateSearchQuery('hola');
    expect(store.filteredPosts.length, 1);
    expect(store.filteredPosts.first.id, 1);

    store.updateSearchQuery('mundo');
    expect(store.filteredPosts.length, 2);
  });

  test('paginación local', () async {
    final posts = List.generate(
      25,
      (i) => PostEntity(userId: 1, id: i, title: 'Post $i', body: 'Contenido $i'),
    );

    when(() => getPosts.call(const NoParams())).thenAnswer((_) async => posts);
    when(() => getLiked.call(const NoParams())).thenAnswer((_) async => <int>{});

    await store.loadInitial();

    expect(store.visiblePosts.length, 10);
    await store.loadMore();
    expect(store.visiblePosts.length, 20);
    await store.loadMore();
    expect(store.visiblePosts.length, 25);
    expect(store.canLoadMore, false);
  });
}
