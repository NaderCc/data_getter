import 'package:datagetter/feature/posts/domain/entities/post_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CardDetalis extends StatelessWidget {
  final PostEntity post ;
  const CardDetalis({super.key, required this.post});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Hero(
        tag: post.id,
        child: Scaffold(
          appBar: AppBar(
            title: Text("PostDetails"),
          ),
          body: Container(
            height: 700.h,

            child: Card(

              margin: EdgeInsets.all(10.w),
              child: Padding(
                padding: EdgeInsets.all(10.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        post.title,
                        style: TextStyle(fontSize: 25.sp, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Expanded(
                      flex: 3,
                      child: Text(
                        post.body,
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w300,
                          color: Colors.indigoAccent,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
