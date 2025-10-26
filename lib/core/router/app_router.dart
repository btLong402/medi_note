import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:medi_note/core/router/guard/route_guard.dart';
import 'package:medi_note/features/auth/router/auth_routes.dart';
import 'package:medi_note/features/dashboard/router/dashboard_routes.dart';
import 'package:medi_note/features/patient/router/patient_routes.dart';
import 'package:medi_note/features/task/router/task_routes.dart';

import 'guard/auth_guard.dart';

@lazySingleton
class AppRouter {
  late final GoRouter router;

  AppRouter() {
    router = GoRouter(
      initialLocation: '/login',
      redirect: (context, state) => _checkGuards(context, state, [AuthGuard()]),
      routes: [
        ...AuthRoutes.routes,
        ...DashboardRoutes.routes,
        ...PatientRoutes.routes,
        ...TaskRoutes.routes,
      ],
    );
  }

  Future<String?> _checkGuards(
    BuildContext context,
    GoRouterState state,
    List<RouteGuard> guards,
  ) async {
    for (final guard in guards) {
      final redirect = await guard.redirect(context, state);
      if (redirect != null) return redirect;
    }
    return null;
  }
}
