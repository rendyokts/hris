import 'package:flutter/material.dart';

class CustomColor {
  static final CustomColor instance = CustomColor._();
  factory CustomColor() => instance;
  CustomColor._();

  Color primary = const Color(0xfff8b522);

  Color success = const Color(0xFF4BAC87);
  Color warning = const Color(0xFFFFD93D);
  Color danger = const Color(0xFFBE3D3D);

  Color white = const Color(0xffffffff);
  Color black = const Color(0xFF151316);
  Color grey = const Color(0xffb9b9b9);

  Color containerDark = const Color(0xff26262b);
  Color backgroundDark = const Color(0xff121212);
  Color greyDark = const Color(0xffB0B3C1);
  Color greyLight = const Color(0xff8288A2);
}
