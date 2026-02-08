import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile/core/constants/constant_routes.dart';
import 'package:mobile/routes/features/auth_routes.dart';
import 'package:mobile/routes/features/main_routes.dart';
import 'package:mobile/routes/features/splash_routes.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

abstract class Routes {
  static final routerConfig = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: ConstantRoutes.splash,
    routes: [...authRoutes, ...splashRoutes, ...mainRoutes],
  );
}
