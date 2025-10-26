import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:medi_note/features/dashboard/domain/entities/dashboard_summary.dart';
import 'package:medi_note/features/dashboard/domain/usecases/watch_dashboard_summary_usecase.dart';

part 'dashboard_state.dart';

@injectable
class DashboardCubit extends Cubit<DashboardState> {
  DashboardCubit(this._watchSummaryUseCase) : super(const DashboardState());

  final WatchDashboardSummaryUseCase _watchSummaryUseCase;

  StreamSubscription? _subscription;

  void start() {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    _subscription?.cancel();
    _subscription = _watchSummaryUseCase().listen((result) {
      result.fold(
        (failure) => emit(
          state.copyWith(isLoading: false, errorMessage: failure.message),
        ),
        (summary) => emit(
          state.copyWith(
            isLoading: false,
            summary: summary,
            errorMessage: null,
          ),
        ),
      );
    });
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
