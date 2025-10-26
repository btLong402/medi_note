import 'package:go_router/go_router.dart';
import 'package:medi_note/core/router/app_routes.dart';
import 'package:medi_note/features/auth/presentation/pages/login_page.dart';

class AuthRoutes {
  static List<GoRoute> get routes => [
    GoRoute(
      path: AppRoutes.loginPage,
      name: 'login',
      builder: (context, state) => const LoginPage(),
    ),
  ];
}
