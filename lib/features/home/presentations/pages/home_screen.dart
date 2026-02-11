import 'package:flutter/material.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/features/home/presentations/widgets/attendance_card_widget.dart';
import 'package:mobile/features/home/presentations/widgets/header_widget.dart';
import 'package:mobile/features/home/presentations/widgets/live_time_widget.dart';
import 'package:mobile/features/home/presentations/widgets/location_card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _color = CustomColor();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _color.backgroundDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderWidget(),
              const SizedBox(height: 28),
              LiveTimeWidget(),
              const SizedBox(height: 28),
              LocationCardWidget(),
              const SizedBox(height: 20),
              AttendanceCardWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
