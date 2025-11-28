import 'package:pinapp_challenge/core/core.dart';
import 'package:pinapp_challenge/data/data.dart';

abstract class CommentRemoteDataSource {
  Future<List<CommentModel>> getCommentsForPost(int postId);
}

class CommentRemoteDataSourceImpl implements CommentRemoteDataSource {
  final CommentsMethodChannel _channel;

  CommentRemoteDataSourceImpl(this._channel);

  @override
  Future<List<CommentModel>> getCommentsForPost(int postId) async {
    try {
      final rawList = await _channel.getCommentsForPost(postId);
      return rawList.map((e) => CommentModel.fromJson(e)).toList();
    } catch (e) {
      throw Failure('Error obteniendo comentarios: $e');
    }
  }
}
