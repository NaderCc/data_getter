import 'package:dartz/dartz.dart';
import 'package:datagetter/feature/posts/data/datasources/post_api_service.dart';
import 'package:datagetter/feature/posts/domain/repo/post_repo.dart';

import '../../domain/entities/post_entity.dart';
import '../../../../core/networking/data_result.dart';

class PostsRepoImpl implements PostsRepo {
  final PostsApiService apiService;

  PostsRepoImpl(this.apiService);

  @override
  Future<Either<Failure,List<PostEntity>>> getAllPosts() async {
    try {
      final posts = await apiService.fetchPostsFromApi();

      final List<PostEntity> entities = posts.cast<PostEntity>();

      return Right(entities);
    } catch (e) {
      return Left(Failure("An Error in loading Posts"));
    }
  }
}
