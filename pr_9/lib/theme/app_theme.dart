import 'package:flutter/material.dart';

abstract final class AppTheme {
  static final light = _build(
    brightness: Brightness.light,
    background: const Color(0xFFF3F4EC),
    bar: const Color(0xFF185342),
    onBar: Colors.white,
    text: const Color(0xFF17382F),
    card: Colors.white,
    accent: const Color(0xFF16634D),
    onAccent: Colors.white,
  );

  static final dark = _build(
    brightness: Brightness.dark,
    background: const Color(0xFF101C1A),
    bar: const Color(0xFF193B34),
    onBar: const Color(0xFFE0FFF1),
    text: const Color(0xFFEDF7F2),
    card: const Color(0xFF20332E),
    accent: const Color(0xFF99E3C0),
    onAccent: const Color(0xFF10372A),
  );

  static ThemeData _build({
    required Brightness brightness,
    required Color background,
    required Color bar,
    required Color onBar,
    required Color text,
    required Color card,
    required Color accent,
    required Color onAccent,
  }) {
    final scheme = ColorScheme.fromSeed(
      seedColor: accent,
      brightness: brightness,
      primary: accent,
      onPrimary: onAccent,
      surface: card,
      onSurface: text,
    );
    final base = ThemeData(colorScheme: scheme);
    return base.copyWith(
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarThemeData(
        backgroundColor: bar,
        foregroundColor: onBar,
        scrolledUnderElevation: 0,
      ),
      textTheme: base.textTheme.apply(bodyColor: text, displayColor: text),
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      iconTheme: IconThemeData(color: accent),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: onAccent,
          elevation: 0,
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
