import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'injection_container.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  getIt.init();
  // Do NOT initialize Firebase Messaging here - it will be done after Firebase.initializeApp()
  // in main.dart to ensure proper initialization order
}
