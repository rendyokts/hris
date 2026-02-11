import 'package:flutter/material.dart';
import 'package:mobile/core/constants/constant_sizes.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/core/themes/themes.dart';
import 'package:mobile/features/history/presentations/models/history_stat.dart';
import 'package:mobile/features/history/presentations/widgets/history_status_colors.dart';

class HistoryStatCardWidget extends StatelessWidget {
  final CustomColor color;
  final HistoryStat stat;

  const HistoryStatCardWidget({
    super.key,
    required this.color,
    required this.stat,
  });

  @override
  Widget build(BuildContext context) {
    final colors = historyStatusColors(color, stat.type);
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.containerDark,
        borderRadius: BorderRadius.circular(ConstantSizes.defaultRadius),
        border: Border.all(
          color: CustomThemes.color.white.withValues(alpha: 0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  stat.label,
                  style: CustomThemes.style.medium.copyWith(
                    color: color.grey,
                    fontSize: 12,
                  ),
                ),
              ),
              Icon(stat.icon, color: colors.fg, size: 18),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            stat.count.toString(),
            style: CustomThemes.style.semiBold.copyWith(
              color: color.white,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}
