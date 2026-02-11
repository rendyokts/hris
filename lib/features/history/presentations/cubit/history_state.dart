import 'package:mobile/features/history/data/history_dummy_data.dart';
import 'package:mobile/features/history/presentations/models/history_item.dart';
import 'package:mobile/features/history/presentations/models/history_stat.dart';

class HistoryState {
  final String selectedPeriod;
  final String selectedStatus;
  final List<HistoryStat> stats;
  final List<HistoryItem> items;
  final bool isLoadingMore;

  const HistoryState({
    required this.selectedPeriod,
    required this.selectedStatus,
    required this.stats,
    required this.items,
    required this.isLoadingMore,
  });

  factory HistoryState.initial() => HistoryState(
    selectedPeriod: HistoryDummyData.selectedPeriod,
    selectedStatus: HistoryDummyData.selectedStatus,
    stats: HistoryDummyData.stats,
    items: HistoryDummyData.items,
    isLoadingMore: HistoryDummyData.isLoadingMore,
  );

  HistoryState copyWith({
    String? selectedPeriod,
    String? selectedStatus,
    List<HistoryStat>? stats,
    List<HistoryItem>? items,
    bool? isLoadingMore,
  }) {
    return HistoryState(
      selectedPeriod: selectedPeriod ?? this.selectedPeriod,
      selectedStatus: selectedStatus ?? this.selectedStatus,
      stats: stats ?? this.stats,
      items: items ?? this.items,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}
