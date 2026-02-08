import 'package:go_router/go_router.dart';
import 'package:mobile/core/constants/constant_routes.dart';
import 'package:mobile/features/home/presentations/pages/home_screen.dart';

List<RouteBase> mainRoutes = [
  GoRoute(
    name: ConstantRoutes.home,
    path: ConstantRoutes.home,
    builder: (context, state) => HomeScreen(),
  ),
];
