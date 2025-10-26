import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medi_note/core/router/guard/route_guard.dart';

class AuthGuard extends RouteGuard {
  @override
  Future<String?> redirect(BuildContext context, GoRouterState state) {
    // Auth guard logic will be connected once global auth status is persisted.
    return Future.value(null);
  }
}
