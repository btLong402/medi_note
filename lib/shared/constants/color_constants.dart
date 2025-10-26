import 'package:flutter/material.dart';

/// Bộ màu gốc cho toàn app.
/// Dùng để ánh xạ sang ResColor hoặc trực tiếp trong AppTheme.
///
/// Quy ước:
/// - Suffix `Light` cho theme sáng.
/// - Suffix `Dark` cho theme tối.
/// - Nếu dùng được cho cả hai => không cần suffix.
final class ColorConstants {
  const ColorConstants._();

  // 🔷 Primary Brand
  static const Color primaryLight = Color(0xFF0061FF);
  static const Color primaryDark = Color(0xFF3B82F6);

  static const Color secondaryLight = Color(0xFF00BFA6);
  static const Color secondaryDark = Color(0xFF10B981);

  static const Color tertiaryLight = Color(0xFFFB923C);
  static const Color tertiaryDark = Color(0xFFF97316);

  static const Color errorLight = Color(0xFFE53935);
  static const Color errorDark = Color(0xFFEF4444);

  // 🔘 Neutral / Text
  static const Color textPrimaryLight = Color(0xFF323832);
  static const Color textPrimaryDark = Color(0xFFF1F1F1);

  static const Color textSecondaryLight = Color(0xFF60646B);
  static const Color textSecondaryDark = Color(0xFFBDBDBD);

  // 🧱 Background / Surface
  static const Color backgroundLight = Color(0xFFF9FAFB);
  static const Color backgroundDark = Color(0xFF0F1115);

  static const Color surfaceLight = Colors.white;
  static const Color surfaceDark = Color(0xFF1E1E1E);

  static const Color appBarColorLight = Colors.white;
  static const Color appBarColorDark = Color(0xFF1F1F1F);

  static const Color boxColorLight = Color(0xFFF2F4F7);
  static const Color boxColorDark = Color(0xFF2C2C2C);

  // 🧭 Borders & Dividers
  static const Color borderColorLight = Color(0xFFE0E0E0);
  static const Color borderColorDark = Color(0xFF3C3C3C);

  static const Color dividerColorLight = Color(0xFFE5E7EB);
  static const Color dividerColorDark = Color(0xFF2E2E2E);

  // 🌗 Misc
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFFACC15);
  static const Color info = Color(0xFF38BDF8);

  // 🎨 Common
  static const Color white = Colors.white;
  static const Color black = Colors.black;
}
