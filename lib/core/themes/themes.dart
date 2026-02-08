import 'package:flutter/material.dart';

abstract class Themes {
  static ThemeData lightTheme = ThemeData();

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Color(0xff0b0b0c),
    colorSchemeSeed: Color(0xfff8b522),
  );
}
