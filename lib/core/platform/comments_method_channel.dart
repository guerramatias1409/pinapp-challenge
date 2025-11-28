import 'package:flutter/services.dart';

class CommentsMethodChannel {
  static const MethodChannel _channel = MethodChannel('comments_channel');

  Future<List<Map<String, dynamic>>> getCommentsForPost(int postId) async {
    final result = await _channel.invokeMethod<List<dynamic>>('getComments', {'postId': postId});

    final list = result ?? [];
    return list
        .cast<Map<dynamic, dynamic>>()
        .map((e) => e.map((k, v) => MapEntry(k.toString(), v)))
        .toList();
  }
}
