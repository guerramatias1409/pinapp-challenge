import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:pinapp_challenge/core/di/service_locator.dart';
import 'package:pinapp_challenge/domain/domain.dart';
import 'package:pinapp_challenge/presentation/pages/post_detail/post_detail_page_strings.dart';
import 'package:pinapp_challenge/presentation/presenters/post_detail/mobx_post_detail.dart';
import 'package:pinapp_challenge/presentation/pages/post_detail/components/post_detail_header.dart';
import 'package:pinapp_challenge/presentation/widgets/z_widgets.dart';

class PostDetailPage extends StatefulWidget {
  const PostDetailPage({super.key, required this.post});

  final PostEntity? post;
  static const routeName = 'postDetail';

  @override
  State<PostDetailPage> createState() => _PostDetailPageState();
}

class _PostDetailPageState extends State<PostDetailPage> {
  final PostDetailStore postDetailStore = sl<PostDetailStore>();

  @override
  void initState() {
    super.initState();
    if (widget.post != null) {
      postDetailStore.init(widget.post!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;

    if (post == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text(PostDetailPageStrings.pageTitle.toUpperCase()),
          backgroundColor: Theme.of(context).colorScheme.surface,
        ),
        body: const Center(child: Text(PostDetailPageStrings.postUnavailable)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(PostDetailPageStrings.pageTitle.toUpperCase()),
        backgroundColor: Theme.of(context).colorScheme.surface,
        actions: [
          Observer(
            builder:
                (_) => TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 1.0, end: postDetailStore.isLiked ? 1.2 : 1.0),
                  duration: const Duration(milliseconds: 150),
                  curve: Curves.easeOut,
                  builder: (context, scale, child) {
                    return Transform.scale(scale: scale, alignment: Alignment.center, child: child);
                  },
                  child: IconButton(
                    key: const Key('detailLikeButton'),
                    icon: Icon(
                      postDetailStore.isLiked ? Icons.favorite : Icons.favorite_border,
                      color: postDetailStore.isLiked ? Colors.red : Colors.grey,
                    ),
                    onPressed: postDetailStore.toggleLike,
                  ),
                ),
          ),
        ],
      ),
      body: Column(
        children: [
          PostDetailHeader(post: post),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                PostDetailPageStrings.comments.toUpperCase(),
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ),

          Expanded(
            child: Observer(
              builder: (_) {
                if (postDetailStore.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (postDetailStore.errorMessage != null) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(postDetailStore.errorMessage!),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: postDetailStore.loadComments,
                          child: const Text(PostDetailPageStrings.retry),
                        ),
                      ],
                    ),
                  );
                }

                final comments = postDetailStore.comments;

                if (comments.isEmpty) {
                  return const Center(child: Text(PostDetailPageStrings.noComments));
                }

                return ListView.builder(
                  key: const Key('commentsListView'),
                  itemCount: comments.length,
                  itemBuilder: (_, index) => CommentListItem(comment: comments[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
