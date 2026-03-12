import 'package:dartz/dartz.dart';
import 'package:datagetter/feature/posts/domain/repo/post_repo.dart';
import '../entities/post_entity.dart';
import '../../../../core/networking/data_result.dart';

class GetPostsUseCase {
  final PostsRepo repository;

  GetPostsUseCase(this.repository);

  Future<Either<Failure,List<PostEntity>>> call() async {
    return await repository.getAllPosts();
  }

}

