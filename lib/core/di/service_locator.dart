import 'package:get_it/get_it.dart';
import 'package:pinapp_challenge/core/core.dart';
import 'package:pinapp_challenge/data/data.dart';
import 'package:pinapp_challenge/domain/domain.dart';
import 'package:pinapp_challenge/presentation/presenters/post_detail/mobx_post_detail.dart';
import 'package:pinapp_challenge/presentation/presenters/post_list/mobx_post_list.dart';
import 'package:pinapp_challenge/presentation/presenters/theme/mobx_theme_store.dart';

final sl = GetIt.instance;

Future<void> initServiceLocator() async {
  // CORE
  sl.registerLazySingleton<DioClient>(() => DioClient());
  sl.registerLazySingleton<CommentsMethodChannel>(() => CommentsMethodChannel());

  // DATASOURCES
  sl.registerLazySingleton<PostRemoteDataSource>(
    () => PostRemoteDataSourceImpl(dio: sl<DioClient>().dio),
  );

  sl.registerLazySingleton<CommentRemoteDataSource>(
    () => CommentRemoteDataSourceImpl(sl<CommentsMethodChannel>()),
  );

  sl.registerLazySingleton<LikedPostsLocalDataSource>(() => LikedPostsLocalDataSourceImpl());

  // REPOSITORIES
  sl.registerLazySingleton<PostRepository>(() => PostRepositoryImpl(sl<PostRemoteDataSource>()));

  sl.registerLazySingleton<CommentRepository>(
    () => CommentRepositoryImpl(sl<CommentRemoteDataSource>()),
  );

  sl.registerLazySingleton<LikedPostsRepository>(
    () => LikedPostsRepositoryImpl(sl<LikedPostsLocalDataSource>()),
  );
  // USECASES
  sl.registerLazySingleton<GetPostsUseCase>(() => GetPostsUseCase(sl<PostRepository>()));

  sl.registerLazySingleton<GetCommentsUseCase>(() => GetCommentsUseCase(sl<CommentRepository>()));

  sl.registerLazySingleton<GetLikedPostsUseCase>(
    () => GetLikedPostsUseCase(sl<LikedPostsRepository>()),
  );

  sl.registerLazySingleton<LikePostUseCase>(() => LikePostUseCase(sl<LikedPostsRepository>()));

  sl.registerLazySingleton<UnlikePostUseCase>(() => UnlikePostUseCase(sl<LikedPostsRepository>()));

  // STORES
  sl.registerLazySingleton<ThemeStore>(() => ThemeStore());

  sl.registerLazySingleton<PostListStore>(
    () => PostListStore(
      getPostsUseCase: sl<GetPostsUseCase>(),
      getLikedPostsUseCase: sl<GetLikedPostsUseCase>(),
      likePostUseCase: sl<LikePostUseCase>(),
      unlikePostUseCase: sl<UnlikePostUseCase>(),
    ),
  );

  sl.registerLazySingleton<PostDetailStore>(
    () => PostDetailStore(
      getCommentsUseCase: sl<GetCommentsUseCase>(),
      getLikedPostsUseCase: sl<GetLikedPostsUseCase>(),
      likePostUseCase: sl<LikePostUseCase>(),
      unlikePostUseCase: sl<UnlikePostUseCase>(),
    ),
  );
}
