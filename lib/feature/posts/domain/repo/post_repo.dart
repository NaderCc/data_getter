import 'package:dartz/dartz.dart';
import '../entities/post_entity.dart';
import '../../../../core/networking/data_result.dart'; 

abstract class PostsRepo {
  Future<Either<Failure,List<PostEntity>>> getAllPosts();
}