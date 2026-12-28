import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class StarbookColors {
  static const background = Color(0xFF09100E);
  static const surfaceLow = Color(0xFF0D1513);
  static const surface = Color(0xFF131B19);
  static const surfaceHigh = Color(0xFF18211F);
  static const surfaceContainerHighest = Color(0xFF1E2825);
  static const foreground = Color(0xFFEEF5F1);
  static const muted = Color(0xFFA5ADA9);
  static const line = Color(0xFF424947);
  static const pink = Color(0xFFFF4791);
  static const rose = Color(0xFFFF89AE);
  static const onPrimary = Color(0xFF61002F);
  static const mint = Color(0xFF34D399);
  static const secondary = Color(0xFF68FCBF);
  static const lavender = Color(0xFFA19AFF);
  static const noirScene = Color(0xFF000000);
}

ThemeData buildStarbookTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  final textTheme = GoogleFonts.manropeTextTheme(base.textTheme).apply(
    bodyColor: StarbookColors.foreground,
    displayColor: StarbookColors.foreground,
  );

  return base.copyWith(
    scaffoldBackgroundColor: StarbookColors.background,
    colorScheme: const ColorScheme.dark(
      primary: StarbookColors.pink,
      onPrimary: Color(0xFF350018),
      secondary: StarbookColors.mint,
      onSecondary: Color(0xFF003B29),
      tertiary: StarbookColors.lavender,
      surface: StarbookColors.surface,
      onSurface: StarbookColors.foreground,
      error: Color(0xFFFF6E84),
    ),
    textTheme: textTheme.copyWith(
      headlineLarge: textTheme.headlineLarge?.copyWith(
        fontWeight: FontWeight.w800,
        height: 1.08,
      ),
      headlineMedium: textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w800,
        height: 1.12,
      ),
      titleLarge: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      titleMedium: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
      bodyMedium: textTheme.bodyMedium?.copyWith(height: 1.45),
    ),
    dividerColor: StarbookColors.line,
    iconTheme: const IconThemeData(color: StarbookColors.foreground),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: StarbookColors.surfaceLow,
      hintStyle: textTheme.bodyMedium?.copyWith(color: StarbookColors.muted),
      labelStyle: textTheme.bodyMedium?.copyWith(color: StarbookColors.muted),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: StarbookColors.line),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: StarbookColors.line),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: StarbookColors.rose, width: 1.4),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: StarbookColors.surfaceHigh,
      behavior: SnackBarBehavior.floating,
    ),
  );
}
