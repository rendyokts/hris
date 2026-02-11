import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile/features/auth/presentations/pages/register_screen.dart';

mixin RegisterCubit on State<RegisterScreen> {
  @override
  void initState() {
    super.initState();
  }

  void onLoginPressed(BuildContext context) {
    context.pop();
  }

  void onRegisterPressed(BuildContext context) {
    context.pop();
  }
}
