import 'package:flutter/material.dart';
import 'package:pinapp_challenge/domain/domain.dart';
import 'package:pinapp_challenge/presentation/pages/post_detail/post_detail_page_strings.dart';

class PostDetailHeader extends StatelessWidget {
  final PostEntity post;

  const PostDetailHeader({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onSurface = theme.colorScheme.onSurface;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Sección TÍTULO
              Text(
                PostDetailPageStrings.title.toUpperCase(),
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 4),
              Text(post.title, style: theme.textTheme.titleLarge),

              const SizedBox(height: 16),

              /// Sección CONTENIDO
              Text(
                PostDetailPageStrings.content.toUpperCase(),
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 4),
              Text(post.body, style: theme.textTheme.bodyMedium?.copyWith(color: onSurface)),
            ],
          ),
        ),
      ),
    );
  }
}
