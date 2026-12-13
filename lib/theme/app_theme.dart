import 'package:flutter/material.dart';
import '../core/colors.dart';

class AppTheme {
  static const display = 'ElMessiri';
  static const body = 'Almarai';

  static ThemeData build() {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.plum,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.plum,
      onPrimary: Colors.white,
      secondary: AppColors.coral,
      onSecondary: Colors.white,
      surface: AppColors.surface,
      onSurface: AppColors.ink,
      error: AppColors.danger,
    );

    final base = ThemeData(useMaterial3: true, colorScheme: scheme);
    final text = base.textTheme;

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.sand,
      splashFactory: InkSparkle.splashFactory,
      textTheme: text.copyWith(
        displaySmall: const TextStyle(
            fontFamily: display, fontSize: 29, height: 1.35, fontWeight: FontWeight.w700, color: AppColors.ink),
        headlineMedium: const TextStyle(
            fontFamily: display, fontSize: 23, height: 1.35, fontWeight: FontWeight.w700, color: AppColors.ink),
        headlineSmall: const TextStyle(
            fontFamily: display, fontSize: 19.5, height: 1.35, fontWeight: FontWeight.w700, color: AppColors.ink),
        titleLarge: const TextStyle(
            fontFamily: display, fontSize: 18, height: 1.3, fontWeight: FontWeight.w700, color: AppColors.ink),
        titleMedium: const TextStyle(
            fontFamily: body, fontSize: 15, height: 1.35, fontWeight: FontWeight.w700, color: AppColors.ink),
        bodyLarge: const TextStyle(
            fontFamily: body, fontSize: 15, height: 1.55, color: AppColors.ink),
        bodyMedium: const TextStyle(
            fontFamily: body, fontSize: 13.5, height: 1.5, color: AppColors.ink),
        bodySmall: const TextStyle(
            fontFamily: body, fontSize: 12, height: 1.4, color: AppColors.muted),
        labelLarge: const TextStyle(
            fontFamily: body, fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.sand,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: AppColors.ink),
        titleTextStyle: TextStyle(
            fontFamily: display, fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.ink),
      ),
      dividerColor: AppColors.line,
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppColors.plumDark,
        contentTextStyle: TextStyle(fontFamily: body, color: Colors.white, fontSize: 13.5),
        behavior: SnackBarBehavior.floating,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        hintStyle: const TextStyle(fontFamily: body, color: AppColors.muted, fontSize: 13.5),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.plum, width: 1.4),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.plum,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: const TextStyle(fontFamily: body, fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.plum,
          minimumSize: const Size(0, 48),
          side: const BorderSide(color: AppColors.line),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: const TextStyle(fontFamily: body, fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.plum,
          textStyle: const TextStyle(fontFamily: body, fontSize: 13.5, fontWeight: FontWeight.w700),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: AppColors.surface,
        selectedColor: AppColors.plum,
        side: const BorderSide(color: AppColors.line),
        labelStyle: const TextStyle(fontFamily: body, fontSize: 13, color: AppColors.ink),
        secondaryLabelStyle: const TextStyle(fontFamily: body, fontSize: 13, color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

/// Shared spacing and radius tokens.
class Gap {
  static const s = SizedBox(height: 8);
  static const m = SizedBox(height: 14);
  static const l = SizedBox(height: 22);
  static const xl = SizedBox(height: 32);
  static const w = SizedBox(width: 8);
}
