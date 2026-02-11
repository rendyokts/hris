import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile/core/components/atoms/atom_badge.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/core/themes/themes.dart';

class HeaderWidget extends StatefulWidget {
  const HeaderWidget({super.key});

  @override
  State<HeaderWidget> createState() => _HeaderWidgetState();
}

class _HeaderWidgetState extends State<HeaderWidget> {
  final _customColor = CustomColor();
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Selamat Pagi,',
                style: CustomThemes.style.regular.copyWith(
                  color: _customColor.grey,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Rendi Oktavian',
                style: CustomThemes.style.semiBold.copyWith(
                  color: _customColor.white,
                  fontSize: 24.sp,
                ),
              ),
              const SizedBox(height: 8),
              AtomBadge(label: 'Senior Engineer', type: AtomBadgeType.warning),
            ],
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: _customColor.grey,
              child: CircleAvatar(
                radius: 28,
                backgroundColor: _customColor.primary.withOpacity(0.15),
                child: Icon(Icons.person, size: 34, color: _customColor.white),
              ),
            ),
            Positioned(
              right: 0,
              bottom: 2,
              child: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: _customColor.primary,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _customColor.backgroundDark,
                    width: 2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
