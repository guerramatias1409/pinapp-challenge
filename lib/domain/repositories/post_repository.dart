import 'package:pinapp_challenge/domain/domain.dart';

abstract class PostRepository {
  Future<List<PostEntity>> getPosts();
}
