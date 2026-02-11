import 'package:flutter/material.dart';
import 'package:mobile/features/history/presentations/models/history_status_type.dart';

class HistoryStat {
  final String label;
  final int count;
  final HistoryStatusType type;

  const HistoryStat({
    required this.label,
    required this.count,
    required this.type,
  });

  IconData get icon {
    switch (type) {
      case HistoryStatusType.success:
        return Icons.check_circle_rounded;
      case HistoryStatusType.warning:
        return Icons.error_rounded;
      case HistoryStatusType.danger:
        return Icons.close_rounded;
    }
  }
}
