import 'package:dio/dio.dart';
import '../models/post_model.dart';

class PostsApiService {
  final Dio dio;
  PostsApiService(this.dio);

  Future<List<PostModel>> fetchPostsFromApi() async {
    final response = await dio.get('https://jsonplaceholder.typicode.com/posts');

    List data = response.data;
    return data.map((json) => PostModel.fromJson(json)).toList();
  }
}