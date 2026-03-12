import 'package:datagetter/feature/posts/data/datasources/post_api_service.dart';
import 'package:datagetter/feature/posts/domain/repo/post_repo.dart';

import '../../domain/entities/post_entity.dart';
import '../../../../core/networking/data_result.dart';

class PostsRepoImpl implements PostsRepo {
  final PostsApiService apiService;

  PostsRepoImpl(this.apiService);

  @override
  Future<DataResult<List<PostEntity>>> getAllPosts() async {
    try {
      final posts = await apiService.fetchPostsFromApi();

      final List<PostEntity> entities = posts
          .map<PostEntity>((model) => model)
          .toList();

      return Success<List<PostEntity>>(entities);
    } catch (e) {
      return Failure("An Error in loading Posts");
    }
  }
}
