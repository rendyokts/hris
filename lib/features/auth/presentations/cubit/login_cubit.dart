import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile/core/constants/constant_routes.dart';
import 'package:mobile/features/auth/presentations/pages/login_screen.dart';

mixin LoginCubit on State<LoginScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void onLoginPressed() {
    context.goNamed(ConstantRoutes.home);
  }

  void onRegisterPressed() {
    context.pushNamed(ConstantRoutes.register);
  }
}
