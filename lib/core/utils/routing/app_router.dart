
import 'package:datagetter/core/utils/routing/routes.dart' show Routes;
import 'package:datagetter/feature/posts/domain/entities/post_entity.dart';
import 'package:datagetter/feature/posts/presentation/screens/card_detalis.dart';
import 'package:datagetter/feature/posts/presentation/screens/home.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
    routes: [
      GoRoute(path: Routes.home,builder: (context, state) => Home()),
      GoRoute(
        path: Routes.cardDetails,
        builder: (context, state) {
          final post = state.extra as PostEntity;
          return CardDetalis(
             post: post,
          );
        },
      ),
    ]
);