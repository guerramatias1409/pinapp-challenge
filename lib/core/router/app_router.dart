import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinapp_challenge/domain/domain.dart';
import 'package:pinapp_challenge/presentation/pages/post_detail/post_detail_page.dart';
import 'package:pinapp_challenge/presentation/pages/post_list/post_list_page.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'rootNavigator',
);

final GoRouter appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: PostListPage.routeName,
      builder: (context, state) => const PostListPage(),
      routes: [
        GoRoute(
          path: 'post/:id',
          name: PostDetailPage.routeName,
          builder: (context, state) {
            final post = state.extra as PostEntity?;
            return PostDetailPage(post: post);
          },
        ),
      ],
    ),
  ],
);
