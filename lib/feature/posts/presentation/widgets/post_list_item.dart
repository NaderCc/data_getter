import 'package:datagetter/feature/posts/domain/entities/post_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PostListItem extends StatefulWidget {
  final List<PostEntity> posts;
  const PostListItem(this.posts, {super.key});

  @override
  State<PostListItem> createState() => _PostListItemState();
}

class _PostListItemState extends State<PostListItem> {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: widget.posts.length,
      itemBuilder: (context, index) {
        final post = widget.posts[index];
        return Card(
          elevation: 2.0.w,
          margin: EdgeInsets.symmetric(vertical: 5.0.h, horizontal: 10.0.w),
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(vertical: 10.0.h, horizontal: 15.0.w),
            title: Text(
              post.title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16.0.sp,
              ),
            ),
            subtitle: Text(
              post.body,
              style: TextStyle(
                fontSize: 14.0.sp,
                color: Colors.grey[700],
              ),
            ),
            trailing: Text(
              post.id.toString(),
              style: TextStyle(
                color: Colors.blue,
              ),
            ),
          ),
        );
      },
      separatorBuilder: (context, index) {
        return Divider(
          color: Colors.indigoAccent,
          thickness: 1.5.w,
        );
      },
    );
  }
}