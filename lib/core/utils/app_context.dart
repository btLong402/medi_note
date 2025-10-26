// lib/core/common/utils/app_context.dart
import 'package:flutter/material.dart';

/// Giữ context gốc của app (từ MaterialApp)
class AppContext {
  static final AppContext _instance = AppContext._internal();
  factory AppContext() => _instance;
  AppContext._internal();

  static BuildContext? _rootContext;

  /// Gán context (thường trong MaterialApp builder)
  static void setRootContext(BuildContext context) {
    _rootContext = context;
  }

  /// Lấy context an toàn
  static BuildContext get context {
    if (_rootContext == null) {
      throw Exception('AppContext.rootContext chưa được khởi tạo!');
    }
    return _rootContext!;
  }
}
