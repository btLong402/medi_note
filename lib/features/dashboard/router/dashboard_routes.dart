import 'package:go_router/go_router.dart';

import 'package:medi_note/core/router/app_routes.dart';
import 'package:medi_note/features/dashboard/presentation/pages/dashboard_page.dart';

class DashboardRoutes {
  static List<GoRoute> get routes => [
    GoRoute(
      path: AppRoutes.dashboardPage,
      name: 'dashboard',
      builder: (context, state) => const DashboardPage(),
    ),
  ];
}
