import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile/core/constants/constant_sizes.dart';

enum AppIconVariant { primary, success, warning, danger, muted }

class AppIconBox extends StatelessWidget {
  final IconData icon;
  final AppIconVariant variant;

  const AppIconBox({
    super.key,
    required this.icon,
    this.variant = AppIconVariant.primary,
  });

  @override
  Widget build(BuildContext context) {
    final baseColor = _getColor();
    return Container(
      width: 40.w,
      height: 40.h,
      decoration: BoxDecoration(
        color: baseColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(ConstantSizes.defaultRadius),
      ),
      child: Center(
        child: Icon(icon, color: baseColor, size: 20.sp),
      ),
    );
  }

  Color _getColor() {
    switch (variant) {
      case AppIconVariant.primary:
        return Colors.blue;
      case AppIconVariant.success:
        return Colors.green;
      case AppIconVariant.warning:
        return Colors.yellow;
      case AppIconVariant.danger:
        return Colors.red;
      case AppIconVariant.muted:
        return Colors.grey;
    }
  }
}
