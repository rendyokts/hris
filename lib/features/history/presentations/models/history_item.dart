import 'package:flutter/material.dart';
import 'package:mobile/features/history/presentations/models/history_status_type.dart';

class HistoryItem {
  final String title;
  final String shift;
  final String status;
  final HistoryStatusType statusType;
  final String checkIn;
  final String checkOut;
  final IconData icon;

  const HistoryItem({
    required this.title,
    required this.shift,
    required this.status,
    required this.statusType,
    required this.checkIn,
    required this.checkOut,
    required this.icon,
  });
}
