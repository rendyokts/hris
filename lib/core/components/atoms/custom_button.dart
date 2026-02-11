import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile/core/constants/constant_sizes.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/core/themes/themes.dart';
import 'package:mobile/helper/color_theme.dart';

enum AppButtonVarian { primary, secondary, tertiary }

class AppButton extends StatelessWidget {
  final AppButtonVarian variant;
  final String label;
  final VoidCallback onPressed;
  final double? width;

  const AppButton({
    super.key,
    this.variant = AppButtonVarian.primary,
    required this.label,
    required this.onPressed,
    this.width = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    if (variant == AppButtonVarian.primary) {
      return ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).primaryColor,
          foregroundColor: CustomColor().black,
          minimumSize: Size(width ?? double.infinity, 54.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ConstantSizes.defaultRadius),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          label,
          style: CustomThemes.style.semiBold.copyWith(
            color: CustomColor().black,
            fontSize: 14.sp,
          ),
        ),
      );
    }
    if (variant == AppButtonVarian.secondary) {
      return OutlinedButton(
        style: OutlinedButton.styleFrom(
          foregroundColor: Theme.of(context).primaryColor,
          side: BorderSide(color: context.greyDarkColor),
          minimumSize: Size(width ?? double.infinity, 54.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ConstantSizes.defaultRadius),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          label,
          style: CustomThemes.style.semiBold.copyWith(
            color: Theme.of(context).primaryColor,
            fontSize: 14.sp,
          ),
        ),
      );
    }
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: Theme.of(context).primaryColor,
        minimumSize: Size(width ?? double.infinity, 54.h),
      ),
      onPressed: onPressed,
      child: Text(
        label,
        style: CustomThemes.style.semiBold.copyWith(
          color: Theme.of(context).primaryColor,
          fontSize: 14.sp,
        ),
      ),
    );
  }
}
