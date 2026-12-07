import 'package:flutter/material.dart';

abstract final class QuizGlassColors {
  static const canvas = Color(0xFF080B1D);
  static const navy = Color(0xFF121A39);
  static const violet = Color(0xFF8A6BFF);
  static const cyan = Color(0xFF7AE7F5);
  static const teal = Color(0xFF42D9C5);
  static const green = Color(0xFF72E6A6);
  static const red = Color(0xFFFF7F91);
  static const amber = Color(0xFFFFD27A);
  static const text = Color(0xFFF4F6FF);
  static const mutedText = Color(0xFFB7BED8);
}

abstract final class QuizGlassTheme {
  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: QuizGlassColors.canvas,
    colorScheme: const ColorScheme.dark(
      primary: QuizGlassColors.cyan,
      secondary: QuizGlassColors.violet,
      surface: Color(0xFF171D37),
      error: QuizGlassColors.red,
      onPrimary: QuizGlassColors.canvas,
      onSecondary: QuizGlassColors.text,
      onSurface: QuizGlassColors.text,
      onError: QuizGlassColors.canvas,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: QuizGlassColors.text,
        fontSize: 32,
        fontWeight: FontWeight.w700,
        height: 1.15,
        letterSpacing: -0.8,
      ),
      headlineMedium: TextStyle(
        color: QuizGlassColors.text,
        fontSize: 25,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: -0.5,
      ),
      titleLarge: TextStyle(
        color: QuizGlassColors.text,
        fontSize: 19,
        fontWeight: FontWeight.w600,
        height: 1.3,
      ),
      titleMedium: TextStyle(
        color: QuizGlassColors.text,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(
        color: QuizGlassColors.text,
        fontSize: 16,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        color: QuizGlassColors.mutedText,
        fontSize: 14,
        height: 1.45,
      ),
      labelLarge: TextStyle(
        color: QuizGlassColors.text,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: Color(0xFF202744),
      contentTextStyle: TextStyle(color: QuizGlassColors.text),
    ),
    visualDensity: VisualDensity.standard,
  );
}
