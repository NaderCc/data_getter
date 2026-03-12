import '../entities/post_entity.dart';
import '../../../../core/networking/data_result.dart'; 

abstract class PostsRepo {
  Future<DataResult<List<PostEntity>>> getAllPosts();
}