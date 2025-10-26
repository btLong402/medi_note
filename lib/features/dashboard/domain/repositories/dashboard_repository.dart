import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/dashboard/domain/entities/dashboard_summary.dart';

abstract class DashboardRepository {
  StreamResult<DashboardSummary> watchSummary();
}
