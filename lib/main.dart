import 'package:flutter/material.dart';

import 'package:medi_note/core/di/injection_container.dart';
import 'package:medi_note/core/router/app_router.dart';
import 'package:medi_note/core/services/reminder_scheduler.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  await getIt<ReminderScheduler>().ensureInitialized();

  runApp(MainApp(appRouter: getIt<AppRouter>()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key, required this.appRouter});

  final AppRouter appRouter;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter.router,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
    );
  }
}
