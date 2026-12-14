import 'package:flutter/widgets.dart';
import 'package:funedu/core/router/app_routes.dart';
import 'package:funedu/features/splash/presentation/pages/splash_page.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  final _rootNavigatorKey = GlobalKey<NavigatorState>();
  final appRouter = GoRouter(
    initialLocation: AppRoutes.splash,
    // navigatorKey: _rootNavigatorKey,
    routes: [
      GoRoute(
          path: AppRoutes.splash,
          builder: (context, state) => const SplashPage(),
      )],
  );
}


