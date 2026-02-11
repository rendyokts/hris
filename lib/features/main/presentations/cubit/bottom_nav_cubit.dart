import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile/features/main/presentations/pages/main_shell_screen.dart';

mixin BottomNavCubit on State<MainShellScreen> {
  void onTabSelected(StatefulNavigationShell navigationShell, int index) {
    navigationShell.goBranch(index);
  }
}
