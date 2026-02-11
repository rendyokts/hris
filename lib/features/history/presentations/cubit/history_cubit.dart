import 'package:bloc/bloc.dart';
import 'package:mobile/features/history/presentations/cubit/history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit() : super(HistoryState.initial());

  void reset() => emit(HistoryState.initial());

  void changePeriod(String period) =>
      emit(state.copyWith(selectedPeriod: period));
  void changeStatus(String status) =>
      emit(state.copyWith(selectedStatus: status));
}
