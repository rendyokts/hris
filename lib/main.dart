import 'package:flutter/material.dart';
import 'package:mobile/core/themes/themes.dart';
import 'package:mobile/routes/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Clean Architecture',
      theme: Themes.darkTheme,
      routerConfig: Routes.routerConfig,
    );
  }
}
