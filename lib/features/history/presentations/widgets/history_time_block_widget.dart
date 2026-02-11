import 'package:flutter/material.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/core/themes/themes.dart';

class HistoryTimeBlockWidget extends StatelessWidget {
  final CustomColor color;
  final String label;
  final String value;

  const HistoryTimeBlockWidget({
    super.key,
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: CustomThemes.style.medium.copyWith(
            color: color.grey,
            fontSize: 11,
            letterSpacing: 0.6,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: CustomThemes.style.semiBold.copyWith(
            color: color.white,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}
