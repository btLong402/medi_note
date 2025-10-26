// lib/core/common/widgets/toast/app_toast.dart

import 'package:flutter/material.dart';
import 'package:medi_note/core/extensions/ext.dart';
import 'package:medi_note/core/utils/app_context.dart';
import 'package:toastification/toastification.dart';

class AppToast {
  static ToastificationItem? _currentToast;

  /// Lấy context từ AppContext
  static BuildContext get _context => AppContext.context;

  /// ===============================
  /// 🎯 Public Methods
  /// ===============================

  static void success({String? message, bool dismissible = true}) => _showToast(
    title: _context.l10n.notifySuccessTitle,
    message: message ?? _context.l10n.notifySuccessMessage,
    type: ToastificationType.success,
    dismissible: dismissible,
  );

  static void error({String? message, bool dismissible = true}) => _showToast(
    title: _context.l10n.notifyErrorTitle,
    message: message ?? _context.l10n.notifyErrorMessage,
    type: ToastificationType.error,
    dismissible: dismissible,
  );

  static void warning({String? message, bool dismissible = true}) => _showToast(
    title: _context.l10n.notifyWarningTitle,
    message: message ?? _context.l10n.notifyWarningMessage,
    type: ToastificationType.warning,
    dismissible: dismissible,
  );

  static void info({String? message, bool dismissible = true}) => _showToast(
    title: _context.l10n.notifyInfoTitle,
    message: message ?? _context.l10n.notifyInfoMessage,
    type: ToastificationType.info,
    dismissible: dismissible,
  );

  static void fastSuccess(String message) =>
      _showFastToast(message: message, type: ToastificationType.success);

  static void fastError(String message) =>
      _showFastToast(message: message, type: ToastificationType.error);

  static void fastWarning(String message) =>
      _showFastToast(message: message, type: ToastificationType.warning);

  static void fastInfo(String message) =>
      _showFastToast(message: message, type: ToastificationType.info);

  static void dismiss() {
    if (_currentToast != null) {
      toastification.dismiss(_currentToast!);
      _currentToast = null;
    }
  }

  /// ===============================
  /// 🔒 Internal Builders
  /// ===============================

  static Future<void> _showToast({
    required String title,
    required String message,
    required ToastificationType type,
    bool dismissible = true,
  }) async {
    dismiss();

    _currentToast = toastification.show(
      context: _context,
      type: type,
      style: ToastificationStyle.fillColored,
      alignment: Alignment.topCenter,
      autoCloseDuration: dismissible
          ? const Duration(seconds: 3)
          : const Duration(days: 365),
      dragToClose: true,
      backgroundColor: Colors.grey.shade900,
      showProgressBar: false,
      dismissDirection: dismissible ? DismissDirection.vertical : null,
      title: Text(title),
      description: Text(message, maxLines: 3, overflow: TextOverflow.ellipsis),
    );
  }

  static Future<void> _showFastToast({
    String? message,
    required ToastificationType type,
  }) async {
    dismiss();

    _currentToast = toastification.show(
      context: _context,
      type: type,
      style: ToastificationStyle.simple,
      alignment: Alignment.center,
      autoCloseDuration: const Duration(seconds: 2),
      dragToClose: true,
      backgroundColor: Colors.black.withValues(alpha: 0.8),
      showProgressBar: false,
      dismissDirection: DismissDirection.none,
      title: Text(
        message ?? '',
        style: const TextStyle(color: Colors.white),
        textAlign: TextAlign.center,
        maxLines: 2,
      ),
    );
  }
}
