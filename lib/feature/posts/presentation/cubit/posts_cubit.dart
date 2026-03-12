import 'package:datagetter/core/base/base_state.dart';
import 'package:datagetter/core/networking/data_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/use_case/get_posts_use_case.dart';

class PostsCubit extends Cubit<BaseState<List<PostEntity>>> {
  final GetPostsUseCase getPostsUseCase;
  List<PostEntity> _allPosts = [];
  PostsCubit(this.getPostsUseCase) : super(InitialState());

  Future<void> getPosts() async {
    emit(LoadingState());

    final result = await getPostsUseCase.call();

    switch (result) {
      case Success(posts: final posts):
        _allPosts = posts;
        emit(SuccessState(posts));
      case Failure(message: final error):
        emit(FailureState(error));
    }
  }

  void searchPosts(String query) {
    if (query.isEmpty) {
      emit(SuccessState(_allPosts));
    } else {
      final filteredList = _allPosts
          .where(
            (post) => post.title.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
      emit(FilterState(filteredList));
    }
  }
}
