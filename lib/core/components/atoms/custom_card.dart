import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile/core/constants/constant_sizes.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/helper/color_theme.dart';

final _customColor = CustomColor();

class CustomCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const CustomCard({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding ?? EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: context.containerColor,
        borderRadius: BorderRadius.circular(ConstantSizes.defaultRadius),
        border: Border.all(
          color: context.isDark
              ? _customColor.grey.withValues(alpha: 0.1)
              : _customColor.grey.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: child,
    );
  }
}
