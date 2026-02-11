import 'package:flutter/material.dart';
import 'package:mobile/core/themes/color_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = CustomColor();

    return Scaffold(
      backgroundColor: color.backgroundDark,
      body: Center(
        child: Text(
          'Profil',
          style: TextStyle(
            color: color.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
