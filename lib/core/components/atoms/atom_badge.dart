import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile/core/constants/constant_sizes.dart';
import 'package:mobile/core/themes/themes.dart';

enum AtomBadgeType { primary, success, warning, danger, muted }

class AtomBadge extends StatelessWidget {
  final String label;
  final AtomBadgeType type;

  const AtomBadge({super.key, required this.label, required this.type});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: _getColor(context).withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(ConstantSizes.defaultRadius),
        border: Border.all(
          color: _getColor(context).withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: CustomThemes.style.medium.copyWith(
          color: _getColor(context),
          fontSize: 12.sp,
        ),
      ),
    );
  }

  Color _getColor(BuildContext context) {
    switch (type) {
      case AtomBadgeType.primary:
        return Colors.blue;
      case AtomBadgeType.success:
        return Colors.green;
      case AtomBadgeType.warning:
        return Colors.orange;
      case AtomBadgeType.danger:
        return Colors.red;
      case AtomBadgeType.muted:
        return Colors.grey;
    }
  }
}
