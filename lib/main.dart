import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:pinapp_challenge/core/core.dart';
import 'package:pinapp_challenge/core/di/service_locator.dart';
import 'package:pinapp_challenge/core/theme/app_theme.dart';
import 'package:pinapp_challenge/presentation/presenters/theme/mobx_theme_store.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initServiceLocator();
  runApp(const PostsApp());
}

class PostsApp extends StatelessWidget {
  const PostsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeStore = sl<ThemeStore>();

    return Observer(
      builder: (context) {
        return MaterialApp.router(
          title: 'Posts App',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeStore.themeMode,
          routerConfig: appRouter,
        );
      },
    );
  }
}
