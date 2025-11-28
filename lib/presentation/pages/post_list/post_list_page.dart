import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:go_router/go_router.dart';
import 'package:pinapp_challenge/core/di/service_locator.dart';
import 'package:pinapp_challenge/domain/domain.dart';
import 'package:pinapp_challenge/presentation/pages/post_detail/post_detail_page.dart';
import 'package:pinapp_challenge/presentation/pages/post_list/post_list_page_strings.dart';
import 'package:pinapp_challenge/presentation/presenters/post_list/mobx_post_list.dart';
import 'package:pinapp_challenge/presentation/presenters/theme/mobx_theme_store.dart';
import 'package:pinapp_challenge/presentation/widgets/z_widgets.dart';

class PostListPage extends StatefulWidget {
  static const routeName = 'postList';
  const PostListPage({super.key});

  @override
  State<PostListPage> createState() => _PostListPageState();
}

class _PostListPageState extends State<PostListPage> {
  final postListStore = sl<PostListStore>();
  final themeStore = sl<ThemeStore>();
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    postListStore.loadInitial();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      postListStore.loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _openDetail(PostEntity post) async {
    await context.pushNamed(
      PostDetailPage.routeName,
      pathParameters: {'id': post.id.toString()},
      extra: post,
    );

    // Al volver, recarga likes desde storage para sincronizar
    await postListStore.loadInitial();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(PostListPageStrings.pageTitle.toUpperCase()),
        backgroundColor: Theme.of(context).colorScheme.surface,
        actions: [
          Observer(
            builder:
                (_) => IconButton(
                  tooltip:
                      themeStore.isDarkMode
                          ? PostListPageStrings.lightMode
                          : PostListPageStrings.darkMode,
                  icon: Icon(themeStore.isDarkMode ? Icons.light_mode : Icons.dark_mode),
                  onPressed: themeStore.toggleTheme,
                ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12).copyWith(top: 12),
            child: TextField(
              key: const Key('searchTextField'),
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: PostListPageStrings.searchLabel,
                border: OutlineInputBorder(),
              ),
              onChanged: postListStore.updateSearchQuery,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Observer(
              builder: (_) {
                if (postListStore.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (postListStore.errorMessage != null) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(postListStore.errorMessage!),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: postListStore.loadInitial,
                          child: const Text(PostListPageStrings.retry),
                        ),
                      ],
                    ),
                  );
                }

                final posts = postListStore.visiblePosts;

                if (posts.isEmpty) {
                  return const Center(child: Text(PostListPageStrings.noPosts));
                }

                return ListView.builder(
                  key: const Key('postsListView'),
                  controller: _scrollController,
                  itemCount: posts.length + (postListStore.canLoadMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index >= posts.length) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    final post = posts[index];

                    return Observer(
                      builder: (context) {
                        return PostListItem(
                          post: post,
                          isLiked: postListStore.isPostLiked(post.id),
                          onTap: () => _openDetail(post),
                          onToggleLike: () => postListStore.toggleLike(post),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
