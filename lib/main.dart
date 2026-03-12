import 'package:datagetter/feature/posts/presentation/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/di/dependency_injection.dart';
import 'core/utils/routing/app_router.dart' show appRouter;
import 'feature/posts/presentation/cubit/posts_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initGetIt();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
          getIt<PostsCubit>()
            ..getPosts(),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        minTextAdapt: true,
        splitScreenMode: true,
        builder:(context, child)=>MaterialApp.router(
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
        title: "DataGetter",
      ),)
    );
  }
}