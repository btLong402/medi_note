import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medi_note/shared/constants/color_constants.dart';

/// AppTheme
/// Dùng cho toàn bộ ứng dụng — bao gồm cả light/dark theme.
final class AppTheme {
  const AppTheme._();

  static ThemeData get light => _theme(
    brightness: Brightness.light,
    primary: ColorConstants.primaryLight,
    secondary: ColorConstants.secondaryLight,
    tertiary: ColorConstants.tertiaryLight,
    error: ColorConstants.errorLight,
    background: ColorConstants.backgroundLight,
    surface: ColorConstants.surfaceLight,
    textColor: ColorConstants.textPrimaryLight,
    borderColor: ColorConstants.borderColorLight,
    dividerColor: ColorConstants.dividerColorLight,
    appBarColor: ColorConstants.appBarColorLight,
    boxColor: ColorConstants.boxColorLight,
  );

  static ThemeData get dark => _theme(
    brightness: Brightness.dark,
    primary: ColorConstants.primaryDark,
    secondary: ColorConstants.secondaryDark,
    tertiary: ColorConstants.tertiaryDark,
    error: ColorConstants.errorDark,
    background: Colors.black,
    surface: ColorConstants.surfaceDark,
    textColor: ColorConstants.textPrimaryDark,
    borderColor: ColorConstants.borderColorDark,
    dividerColor: ColorConstants.dividerColorDark,
    appBarColor: ColorConstants.appBarColorDark,
    boxColor: ColorConstants.boxColorDark,
  );

  /// Core theme builder
  static ThemeData _theme({
    required Brightness brightness,
    required Color primary,
    required Color secondary,
    required Color tertiary,
    required Color error,
    required Color background,
    required Color surface,
    required Color textColor,
    required Color borderColor,
    required Color dividerColor,
    required Color appBarColor,
    required Color boxColor,
  }) {
    final isLight = brightness == Brightness.light;
    final baseColor = textColor.withValues(alpha: 0.8);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      scaffoldBackgroundColor: background,
      fontFamily: GoogleFonts.lexend().fontFamily,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      primaryColor: primary,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: primary,
        onPrimary: ColorConstants.white,
        secondary: secondary,
        onSecondary: ColorConstants.white,
        tertiary: tertiary,
        onTertiary: isLight ? ColorConstants.white : ColorConstants.black,
        error: error,
        onError: ColorConstants.white,
        surface: surface,
        onSurface: textColor,
        surfaceTint: Colors.transparent,
        outline: borderColor,
        outlineVariant: dividerColor,
        shadow: Colors.transparent,
        scrim: Colors.black.withValues(alpha: 0.4),
      ),
      textTheme: TextTheme(
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
        titleMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: baseColor,
        ),
        titleSmall: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: textColor.withValues(alpha: 0.6),
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: baseColor,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: textColor.withValues(alpha: 0.7),
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w300,
          color: textColor.withValues(alpha: 0.5),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: appBarColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: textColor),
        titleTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(iconColor: WidgetStatePropertyAll<Color>(textColor)),
      ),
      iconTheme: IconThemeData(color: textColor),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isLight ? const Color(0xFFF9FAFB) : boxColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: primary, width: 1.5),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: isLight ? Colors.white : boxColor,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
        ),
      ),
      cardTheme: CardThemeData(
        color: isLight ? Colors.white : boxColor,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: isLight ? Colors.white : const Color(0xFF1F1F1F),
        selectedItemColor: primary,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
      ),
    );
  }
}
