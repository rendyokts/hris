import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobile/core/themes/color_theme.dart';

final _customColor = CustomColor();

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: _customColor.primary,
      hintColor: _customColor.primary,
      scaffoldBackgroundColor: _customColor.white,
      appBarTheme: AppBarTheme(
        iconTheme: IconThemeData(color: _customColor.primary),
        surfaceTintColor: Colors.transparent,
        shadowColor: _customColor.black.withValues(alpha: 0.1),
        elevation: 6,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          color: _customColor.black,
        ),
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme().apply(
        bodyColor: _customColor.black,
        displayColor: _customColor.black,
      ),
      colorScheme: ColorScheme.light(
        primary: _customColor.primary,
        error: _customColor.danger,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: _customColor.white,
        selectedItemColor: _customColor.primary,
        unselectedItemColor: _customColor.grey,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _customColor.primary,
          foregroundColor: _customColor.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      primaryColor: _customColor.primary,
      hintColor: _customColor.primary,
      scaffoldBackgroundColor: _customColor.black,
      appBarTheme: AppBarTheme(
        backgroundColor: _customColor.black,
        iconTheme: IconThemeData(color: _customColor.white),
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          color: _customColor.white,
        ),
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme().apply(
        bodyColor: _customColor.white,
        displayColor: _customColor.white,
      ),
      colorScheme: ColorScheme.dark(
        primary: _customColor.primary,
        error: _customColor.danger,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: _customColor.black,
        selectedItemColor: _customColor.primary,
        unselectedItemColor: _customColor.grey,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _customColor.primary,
          foregroundColor: _customColor.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      ),
    );
  }
}
