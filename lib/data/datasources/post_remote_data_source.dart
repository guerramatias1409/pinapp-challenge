import 'package:dio/dio.dart';
import 'package:pinapp_challenge/core/core.dart';
import 'package:pinapp_challenge/data/data.dart';

abstract class PostRemoteDataSource {
  Future<List<PostModel>> getPosts();
}

class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  final Dio dio;

  PostRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<PostModel>> getPosts() async {
    try {
      final response = await dio.get('/posts');
      final data = response.data as List<dynamic>;
      return data.map((e) => PostModel.fromJson(e as Map<String, dynamic>)).toList();
    } catch (e) {
      throw Failure('Error obteniendo posts: $e');
    }
  }
}
