import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EtchColors {
  static const bg = Color(0xFFF6F7F6);
  static const surface = Colors.white;
  static const ink = Color(0xFF1F1F1F);
  static const muted = Color(0xFF6B7280);
  static const line = Color(0xFFE6E8E7);
  static const dark = Color(0xFF2B2B2C);
  static const darkSoft = Color(0xFF3A3A3B);
  static const teal = Color(0xFF97BCC2);
  static const tealDeep = Color(0xFF5E8F97);
  static const tealSoft = Color(0xFFDCEBEC);
  static const sand = Color(0xFFEAE6DD);
  static const green = Color(0xFF7FAE8A);
}

class EtchTheme {
  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: EtchColors.bg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: EtchColors.tealDeep,
        primary: EtchColors.tealDeep,
        secondary: EtchColors.teal,
        surface: EtchColors.surface,
        onSurface: EtchColors.ink,
      ),
    );
    final text = GoogleFonts.dmSansTextTheme(base.textTheme).apply(
      bodyColor: EtchColors.ink,
      displayColor: EtchColors.ink,
    );
    return base.copyWith(
      textTheme: text.copyWith(
        displayLarge: GoogleFonts.dmSerifDisplay(
          fontSize: 54,
          height: 1.02,
          color: EtchColors.ink,
        ),
        displayMedium: GoogleFonts.dmSerifDisplay(
          fontSize: 40,
          height: 1.08,
          color: EtchColors.ink,
        ),
        headlineMedium: GoogleFonts.dmSerifDisplay(
          fontSize: 30,
          height: 1.15,
          color: EtchColors.ink,
        ),
        titleLarge: text.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
        titleMedium: text.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.1,
        ),
        bodyLarge: text.bodyLarge?.copyWith(height: 1.6, color: EtchColors.muted),
        bodyMedium: text.bodyMedium?.copyWith(height: 1.55, color: EtchColors.muted),
        labelLarge: text.labelLarge?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: EtchColors.ink,
      ),
    );
  }
}
