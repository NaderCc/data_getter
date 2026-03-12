import 'package:datagetter/feature/posts/data/datasources/post_api_service.dart';
import 'package:datagetter/feature/posts/data/repository/posts_repo_impl.dart';
import 'package:datagetter/feature/posts/domain/repo/post_repo.dart';
import 'package:datagetter/feature/posts/domain/use_case/get_posts_use_case.dart';
import 'package:datagetter/feature/posts/presentation/cubit/posts_cubit.dart';
import 'package:dio/dio.dart' show Dio, BaseOptions;
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> initGetIt() async {
  getIt.registerLazySingleton<Dio>(() => Dio(
    BaseOptions(
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'User-Agent': 'PostmanRuntime/7.28.4',
      },
    ),
  ));
  getIt.registerFactory(() => PostsCubit(getIt()));
  getIt.registerLazySingleton(() => GetPostsUseCase(getIt()));
  getIt.registerLazySingleton<PostsRepo>(() => PostsRepoImpl(getIt()));
  getIt.registerLazySingleton(() => PostsApiService(getIt()));

}
