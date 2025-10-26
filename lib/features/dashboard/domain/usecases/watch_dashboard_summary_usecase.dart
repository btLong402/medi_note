import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/dashboard/domain/entities/dashboard_summary.dart';
import 'package:medi_note/features/dashboard/domain/repositories/dashboard_repository.dart';

@lazySingleton
class WatchDashboardSummaryUseCase
    extends StreamUseCaseNoParams<DashboardSummary> {
  WatchDashboardSummaryUseCase(this._repository);

  final DashboardRepository _repository;

  @override
  StreamResult<DashboardSummary> call() {
    return _repository.watchSummary();
  }
}
