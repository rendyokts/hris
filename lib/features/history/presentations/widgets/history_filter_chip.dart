import 'package:flutter/material.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/core/themes/themes.dart';

class HistoryFilterChip extends StatelessWidget {
  final CustomColor color;
  final IconData icon;
  final String label;

  const HistoryFilterChip({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: color.primary, width: 1.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: color.primary, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: CustomThemes.style.medium.copyWith(
                color: color.white,
                fontSize: 12,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Icon(Icons.keyboard_arrow_down, color: color.primary, size: 18),
        ],
      ),
    );
  }
}
