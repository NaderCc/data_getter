import 'dart:math';

import 'package:datagetter/core/base/base_state.dart';
import 'package:datagetter/feature/posts/presentation/cubit/posts_cubit.dart';
import 'package:datagetter/feature/posts/presentation/widgets/carousel_widget.dart';
import 'package:datagetter/feature/posts/presentation/widgets/post_list_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/post_search_bar.dart';

class Home extends StatelessWidget {
  const Home({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Posts"),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: PostSearchDelegate(
                  BlocProvider.of<PostsCubit>(context),
                ),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<PostsCubit, BaseState>(
        builder: (context, state) {
          if (state is LoadingState) {
            return Center(child: CircularProgressIndicator());
          } else if (state is SuccessState) {
            return Column(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(), // to create borders surrounding it
                    ),
                    child: PostSlider(state.posts),
                  ),
                ),
                // ListView displaying the posts
                Expanded(flex: 2, child: PostListItem(state.posts)),
              ],
            );
          } else if (state is FailureState) {
            return Center(
              child: Container(
                child: Column(
                  children: [
                    Expanded(flex:3
                  ,child: Text(state.message,style: TextStyle(fontSize: 30.sp),)),
                    Expanded(
                      flex: 1,
                      child: Container(
                        width: 200.w,
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<PostsCubit>().getPosts();
                          },
                          child: Icon(
                            Icons.cached_outlined,
                            size: 60.r,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    ),
                    Expanded(flex: 3
                        ,child: 20.verticalSpace),
                  ],
                ),
              ),
            );
          }
          return Center(child: Text('No posts '));
        },
      ),
    );
  }
}
