import 'package:flutter/material.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/core/themes/themes.dart';

class TimeInfoWidget extends StatefulWidget {
  final String label;
  final String time;
  final String sub;
  final IconData icon;

  const TimeInfoWidget({
    super.key,
    required this.label,
    required this.time,
    required this.sub,
    required this.icon,
  });

  @override
  _TimeInfoWidgetState createState() => _TimeInfoWidgetState();
}

class _TimeInfoWidgetState extends State<TimeInfoWidget> {
  final _customColor = CustomColor();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(widget.icon, color: _customColor.greyDark, size: 20),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: CustomThemes.style.regular.copyWith(
                  color: _customColor.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            widget.time,
            style: CustomThemes.style.semiBold.copyWith(
              color: _customColor.white,
              fontSize: 24,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            widget.sub,
            style: CustomThemes.style.regular.copyWith(
              color: _customColor.grey,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
