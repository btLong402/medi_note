import 'package:go_router/go_router.dart';
import 'package:medi_note/core/router/app_routes.dart';
import 'package:medi_note/features/patient/presentation/pages/patients_page.dart';

class PatientRoutes {
  static List<GoRoute> get routes => [
    GoRoute(
      path: AppRoutes.patientsPage,
      name: 'patients',
      builder: (context, state) => const PatientsPage(),
    ),
  ];
}
