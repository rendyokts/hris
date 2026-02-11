import 'package:go_router/go_router.dart';
import 'package:mobile/core/constants/constant_routes.dart';
import 'package:mobile/features/history/presentations/pages/history_screen.dart';
import 'package:mobile/features/home/presentations/pages/home_screen.dart';
import 'package:mobile/features/main/presentations/pages/main_shell_screen.dart';
import 'package:mobile/features/profile/presentations/pages/profile_screen.dart';

List<RouteBase> mainRoutes = [
  StatefulShellRoute.indexedStack(
    builder: (context, state, navigationShell) => MainShellScreen(
      navigationShell: navigationShell,
    ),
    branches: [
      StatefulShellBranch(
        routes: [
          GoRoute(
            name: ConstantRoutes.home,
            path: ConstantRoutes.home,
            builder: (context, state) => const HomeScreen(),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            name: ConstantRoutes.history,
            path: ConstantRoutes.history,
            builder: (context, state) => const HistoryScreen(),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            name: ConstantRoutes.profile,
            path: ConstantRoutes.profile,
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
    ],
  ),
];
