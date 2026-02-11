import 'package:flutter/material.dart';
import 'package:mobile/features/history/presentations/models/history_item.dart';
import 'package:mobile/features/history/presentations/models/history_stat.dart';
import 'package:mobile/features/history/presentations/models/history_status_type.dart';

class HistoryDummyData {
  static const String selectedPeriod = 'Januari 2026';
  static const String selectedStatus = 'Semua Status';
  static const bool isLoadingMore = true;

  static const List<HistoryStat> stats = [
    HistoryStat(label: 'HADIR', count: 22, type: HistoryStatusType.success),
    HistoryStat(label: 'TERLAMBAT', count: 4, type: HistoryStatusType.warning),
    HistoryStat(label: 'ALPHA', count: 0, type: HistoryStatusType.danger),
  ];

  static final List<HistoryItem> items = [
    HistoryItem(
      title: 'Hari Ini',
      shift: 'Shift Pagi • 08:00 - 17:00',
      status: 'Belum Check-in',
      statusType: HistoryStatusType.warning,
      checkIn: '--:--',
      checkOut: '--:--',
      icon: Icons.hourglass_bottom_rounded,
    ),
    HistoryItem(
      title: 'Minggu, 4 Januari',
      shift: 'Shift Pagi • 08:00 - 17:00',
      status: 'Tepat Waktu',
      statusType: HistoryStatusType.success,
      checkIn: '07:45',
      checkOut: '17:15',
      icon: Icons.check_circle_rounded,
    ),
    HistoryItem(
      title: 'Sabtu, 3 Januari',
      shift: 'Shift Pagi • 08:00 - 17:00',
      status: 'Terlambat',
      statusType: HistoryStatusType.danger,
      checkIn: '09:15',
      checkOut: '17:10',
      icon: Icons.timer_off_rounded,
    ),
    HistoryItem(
      title: 'Jumat, 2 Januari',
      shift: 'Shift Pagi • 08:00 - 17:00',
      status: 'Tepat Waktu',
      statusType: HistoryStatusType.success,
      checkIn: '07:45',
      checkOut: '17:15',
      icon: Icons.check_circle_rounded,
    ),
  ];
}
