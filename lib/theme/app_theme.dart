import 'package:flutter/material.dart';

abstract final class AppColors {
  static const paper = Color(0xFFF2EBDD);
  static const paperDeep = Color(0xFFE5DCCB);
  static const ink = Color(0xFF182018);
  static const muted = Color(0xFF586057);
  static const moss = Color(0xFF3F573E);
  static const blue = Color(0xFF23508A);
  static const red = Color(0xFFA13A32);
  static const brass = Color(0xFFC69A3A);
  static const stone = Color(0xFFB7B0A1);
}

ThemeData buildAppTheme({required bool highContrast}) {
  final paper = highContrast ? Colors.white : AppColors.paper;
  final ink = highContrast ? Colors.black : AppColors.ink;
  final muted = highContrast ? const Color(0xFF222222) : AppColors.muted;
  final moss = highContrast ? Colors.black : AppColors.moss;

  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: paper,
    colorScheme: ColorScheme.light(
      primary: moss,
      onPrimary: paper,
      secondary: AppColors.brass,
      onSecondary: ink,
      surface: paper,
      onSurface: ink,
      error: AppColors.red,
      outline: highContrast ? Colors.black : AppColors.stone,
    ),
  );

  return base.copyWith(
    textTheme: base.textTheme
        .apply(bodyColor: ink, displayColor: ink, fontFamily: 'Arial')
        .copyWith(
          displayLarge: TextStyle(
            color: ink,
            fontSize: 72,
            height: .91,
            fontWeight: FontWeight.w900,
            letterSpacing: -3.5,
          ),
          displayMedium: TextStyle(
            color: ink,
            fontSize: 52,
            height: .94,
            fontWeight: FontWeight.w900,
            letterSpacing: -2,
          ),
          headlineLarge: TextStyle(
            color: ink,
            fontSize: 34,
            height: 1,
            fontWeight: FontWeight.w900,
            letterSpacing: -1,
          ),
          headlineMedium: TextStyle(
            color: ink,
            fontSize: 25,
            height: 1.05,
            fontWeight: FontWeight.w900,
            letterSpacing: -.5,
          ),
          titleLarge: TextStyle(
            color: ink,
            fontSize: 20,
            height: 1.12,
            fontWeight: FontWeight.w900,
          ),
          bodyLarge: TextStyle(color: muted, fontSize: 18, height: 1.48),
          bodyMedium: TextStyle(color: ink, fontSize: 15, height: 1.48),
          bodySmall: TextStyle(color: muted, fontSize: 12, height: 1.4),
          labelLarge: TextStyle(
            color: ink,
            fontSize: 12,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
          ),
        ),
    dividerColor: highContrast ? Colors.black : AppColors.stone,
    focusColor: AppColors.brass,
    splashColor: AppColors.brass.withValues(alpha: .18),
    switchTheme: SwitchThemeData(
      trackOutlineColor: WidgetStatePropertyAll(ink),
      thumbColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected) ? paper : ink,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.selected) ? moss : AppColors.stone,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: paper,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.zero,
        borderSide: BorderSide(color: ink, width: 2),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.zero,
        borderSide: BorderSide(color: AppColors.brass, width: 4),
      ),
    ),
  );
}
