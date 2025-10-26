import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:medi_note/core/router/app_routes.dart';
import 'package:medi_note/core/di/injection_container.dart';
import 'package:medi_note/features/patient/domain/entities/patient.dart';
import 'package:medi_note/features/patient/domain/usecases/get_patient_usecase.dart';
import 'package:medi_note/features/task/presentation/pages/tasks_page.dart';

class TaskRoutes {
  static List<GoRoute> get routes => [
    GoRoute(
      path: AppRoutes.patientTasksPage,
      name: 'patientTasks',
      builder: (context, state) {
        final patientIdParam = state.pathParameters['patientId'];
        final patientId = int.tryParse(patientIdParam ?? '');
        if (patientId == null) {
          return const _InvalidRoutePage();
        }
        final patient = state.extra is PatientEntity
            ? state.extra as PatientEntity
            : null;
        return _TasksRoutePage(patientId: patientId, initialPatient: patient);
      },
    ),
  ];
}

class _TasksRoutePage extends StatefulWidget {
  const _TasksRoutePage({required this.patientId, this.initialPatient});

  final int patientId;
  final PatientEntity? initialPatient;

  @override
  State<_TasksRoutePage> createState() => _TasksRoutePageState();
}

class _TasksRoutePageState extends State<_TasksRoutePage> {
  late Future<PatientEntity?> _patientFuture;

  @override
  void initState() {
    super.initState();
    _patientFuture = _loadPatient();
  }

  Future<PatientEntity?> _loadPatient() async {
    if (widget.initialPatient != null) {
      return widget.initialPatient;
    }

    final getPatientUseCase = getIt<GetPatientUseCase>();
    final result = await getPatientUseCase(widget.patientId);
    return result.fold((failure) => null, (patient) => patient);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PatientEntity?>(
      future: _patientFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final patient = snapshot.data;
        if (patient == null) {
          return const _InvalidRoutePage();
        }

        return TasksPage(patient: patient);
      },
    );
  }
}

class _InvalidRoutePage extends StatelessWidget {
  const _InvalidRoutePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tasks')),
      body: const Center(child: Text('Unable to load patient tasks')),
    );
  }
}
