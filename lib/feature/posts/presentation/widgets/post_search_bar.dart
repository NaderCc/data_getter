
import 'package:datagetter/core/base/base_state.dart';
import 'package:datagetter/feature/posts/presentation/cubit/posts_cubit.dart';
import 'package:datagetter/feature/posts/presentation/widgets/post_list_item.dart' show PostListItem;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class PostSearchDelegate extends SearchDelegate {
  final PostsCubit postCubit;

  PostSearchDelegate(this.postCubit);

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: Icon(Icons.clear),
        onPressed: () {
          query = '';
          postCubit.searchPosts(query);
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
        postCubit.getPosts();
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    postCubit.searchPosts(query);
    return BlocBuilder<PostsCubit, BaseState>(
      builder: (context, state) {
        if (state is FilterState) {
          final results = state.filteredPosts;
          return PostListItem(results);
        } else if (state is LoadingState) {
          return Center(child: CircularProgressIndicator());
        } else if (state is FailureState) {
          return Center(child: Text(state.message));
        }
        return Center(child: Text('No posts available.'));
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    postCubit.searchPosts(query);
    return BlocBuilder<PostsCubit, BaseState>(
      builder: (context, state) {
        if (state is FilterState) {
          final suggestions = state.filteredPosts;
          return PostListItem(suggestions);
        } else if (state is LoadingState) {
          return Center(child: CircularProgressIndicator());
        } else if (state is FailureState) {
          return Center(child: Text(state.message));
        }
        return Center(child: Text('No posts available.'));
      },
    );
  }
}
