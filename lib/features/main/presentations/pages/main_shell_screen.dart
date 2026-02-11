import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile/core/components/organism/bottom_bar.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/features/main/presentations/cubit/bottom_nav_cubit.dart';

class MainShellScreen extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const MainShellScreen({super.key, required this.navigationShell});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> with BottomNavCubit {
  final _customColor = CustomColor();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _customColor.backgroundDark,
      body: widget.navigationShell,
      bottomNavigationBar: AppBottomBar(
        currentIndex: widget.navigationShell.currentIndex,
        onTap: (index) => onTabSelected(widget.navigationShell, index),
        items: const [
          AppBottomBarItem(label: 'Beranda', icon: Icons.home_rounded),
          AppBottomBarItem(label: 'Riwayat', icon: Icons.history_rounded),
          AppBottomBarItem(label: 'Profil', icon: Icons.person_rounded),
        ],
      ),
    );
  }
}
