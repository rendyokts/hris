import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/core/themes/themes.dart';

class LiveTimeWidget extends StatefulWidget {
  const LiveTimeWidget({Key? key}) : super(key: key);

  @override
  _LiveTimeWidgetState createState() => _LiveTimeWidgetState();
}

class _LiveTimeWidgetState extends State<LiveTimeWidget> {
  final _customColor = CustomColor();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: _customColor.primary.withValues(alpha: 0.8),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'LIVE TIME',
              style: CustomThemes.style.regular.copyWith(
                color: _customColor.primary,
                fontSize: 12.sp,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        RichText(
          text: TextSpan(
            style: CustomThemes.style.bold.copyWith(
              fontSize: 48,
              fontWeight: FontWeight.w700,
              color: _customColor.white,
            ),
            children: [
              const TextSpan(text: '16:51:'),
              TextSpan(
                text: '27',
                style: CustomThemes.style.bold.copyWith(
                  color: _customColor.primary,
                  fontSize: 48,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Senin, 5 Januari 2026',
          style: CustomThemes.style.regular.copyWith(
            color: _customColor.greyDark,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
