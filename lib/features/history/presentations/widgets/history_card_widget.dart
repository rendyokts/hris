import 'package:flutter/material.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/core/themes/themes.dart';
import 'package:mobile/features/history/presentations/models/history_item.dart';
import 'package:mobile/features/history/presentations/widgets/history_status_colors.dart';
import 'package:mobile/features/history/presentations/widgets/history_time_block_widget.dart';

class HistoryCardWidget extends StatelessWidget {
  final CustomColor color;
  final HistoryItem item;

  const HistoryCardWidget({super.key, required this.color, required this.item});

  @override
  Widget build(BuildContext context) {
    final colors = historyStatusColors(color, item.statusType);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.containerDark,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: colors.bg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(item.icon, color: colors.fg, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: CustomThemes.style.semiBold.copyWith(
                        color: color.white,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.shift,
                      style: CustomThemes.style.regular.copyWith(
                        color: color.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colors.bg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  item.status,
                  style: CustomThemes.style.medium.copyWith(
                    color: colors.fg,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(height: 1, color: Colors.white10),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: HistoryTimeBlockWidget(
                  color: color,
                  label: 'JAM MASUK',
                  value: item.checkIn,
                ),
              ),
              Container(width: 1, height: 30, color: Colors.white10),
              Expanded(
                child: HistoryTimeBlockWidget(
                  color: color,
                  label: 'JAM PULANG',
                  value: item.checkOut,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
