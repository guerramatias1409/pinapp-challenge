import 'package:flutter/material.dart';
import 'package:pinapp_challenge/domain/domain.dart';

class CommentListItem extends StatelessWidget {
  const CommentListItem({super.key, required this.comment});

  final CommentEntity comment;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(comment.name, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(comment.email, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 8),
            Text(comment.body),
          ],
        ),
      ),
    );
  }
}
