import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/core/themes/themes.dart';
import 'package:mobile/features/history/presentations/cubit/history_cubit.dart';
import 'package:mobile/features/history/presentations/cubit/history_state.dart';
import 'package:mobile/features/history/presentations/widgets/filter_header_widget.dart';
import 'package:mobile/features/history/presentations/widgets/history_card_widget.dart';
import 'package:mobile/features/history/presentations/widgets/history_filter_chip.dart';
import 'package:mobile/features/history/presentations/widgets/history_loading_more_widget.dart';
import 'package:mobile/features/history/presentations/widgets/history_stat_card_widget.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HistoryCubit(),
      child: const _HistoryView(),
    );
  }
}

class _HistoryView extends StatelessWidget {
  const _HistoryView();

  @override
  Widget build(BuildContext context) {
    final color = CustomColor();

    return Scaffold(
      backgroundColor: color.backgroundDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  'Riwayat Absensi',
                  style: CustomThemes.style.semiBold.copyWith(
                    color: color.white,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(height: 22),
              const FilterHeaderWidget(),
              const SizedBox(height: 12),
              BlocBuilder<HistoryCubit, HistoryState>(
                builder: (context, state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: HistoryFilterChip(
                              color: color,
                              icon: Icons.calendar_month_rounded,
                              label: state.selectedPeriod,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: HistoryFilterChip(
                              color: color,
                              icon: Icons.tune_rounded,
                              label: state.selectedStatus,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: state.stats
                            .map(
                              (stat) => Expanded(
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    right: stat != state.stats.last ? 8 : 0,
                                  ),
                                  child: HistoryStatCardWidget(
                                    color: color,
                                    stat: stat,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Daftar Kehadiran',
                        style: CustomThemes.style.semiBold.copyWith(
                          color: color.white,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...state.items.map(
                        (item) => HistoryCardWidget(color: color, item: item),
                      ),
                      const SizedBox(height: 18),
                      if (state.isLoadingMore)
                        HistoryLoadingMoreWidget(color: color),
                    ],
                  );
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
