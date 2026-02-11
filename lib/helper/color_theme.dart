import 'package:flutter/material.dart';
import 'package:mobile/core/themes/color_theme.dart';

final _customColor = CustomColor();

extension AppColor on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  Color get blackWhiteColor {
    return isDark ? _customColor.white : _customColor.black;
  }

  Color get containerColor {
    return isDark ? _customColor.containerDark : _customColor.white;
  }

  Color get backgroundColor {
    return isDark ? _customColor.backgroundDark : _customColor.white;
  }

  Color get greyDarkColor {
    return isDark ? _customColor.grey : _customColor.greyLight;
  }
}
