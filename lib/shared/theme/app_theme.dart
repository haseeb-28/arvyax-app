import 'package:flutter/material.dart';

/// Light, calm palette — Apple-style meditation app feel.
class AppTheme {
  AppTheme._();

  static const Color sand = Color(0xFFF5F2EC);
  static const Color mist = Color(0xFFE8E6E1);
  static const Color ink = Color(0xFF1C1C1E);
  static const Color inkMuted = Color(0xFF6E6E73);
  static const Color accent = Color(0xFF5B7C6B);
  static const Color accentSoft = Color(0xFF8FA99A);

  static ThemeData light() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accent,
        brightness: Brightness.light,
        surface: sand,
      ),
      scaffoldBackgroundColor: sand,
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: ink,
      ),
      chipTheme: ChipThemeData(
        side: BorderSide(color: ink.withValues(alpha: 0.08)),
        backgroundColor: Colors.white.withValues(alpha: 0.6),
        labelStyle: const TextStyle(color: ink, fontWeight: FontWeight.w500),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.85),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: ink.withValues(alpha: 0.08)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: ink.withValues(alpha: 0.08)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: accent, width: 1.4),
        ),
      ),
    );
    return base.copyWith(
      textTheme: base.textTheme.apply(
        bodyColor: ink,
        displayColor: ink,
      ),
    );
  }
}
