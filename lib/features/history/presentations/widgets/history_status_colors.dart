import 'package:flutter/material.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/features/history/presentations/models/history_status_type.dart';

class HistoryStatusColors {
  final Color fg;
  final Color bg;

  const HistoryStatusColors({required this.fg, required this.bg});
}

HistoryStatusColors historyStatusColors(
  CustomColor color,
  HistoryStatusType type,
) {
  switch (type) {
    case HistoryStatusType.success:
      return const HistoryStatusColors(
        fg: Color(0xFF2BB673),
        bg: Color(0x1A2BB673),
      );
    case HistoryStatusType.warning:
      return HistoryStatusColors(
        fg: color.primary,
        bg: color.primary.withOpacity(0.16),
      );
    case HistoryStatusType.danger:
      return const HistoryStatusColors(
        fg: Color(0xFFDA3C3C),
        bg: Color(0x1ADA3C3C),
      );
  }
}
