import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile/config/custom_config.dart';
import 'package:mobile/routes/routes.dart';
import 'package:mobile/utils/theme_manager.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
        return ScreenUtilInit(
          designSize: orientation == Orientation.portrait
              ? const Size(375, 812)
              : const Size(812, 375),
          builder: (context, _) {
            return ValueListenableBuilder(
              valueListenable: ThemeManager().themeMode,
              builder: (context, themeMode, _) {
                return MaterialApp.router(
                  title: 'Nafanesia Academy Batch 1',
                  theme: AppTheme.darkTheme,
                  darkTheme: AppTheme.darkTheme,
                  themeMode: themeMode,
                  routerConfig: Routes.routerConfig,
                );
              },
            );
          },
        );
      },
    );
  }
}
