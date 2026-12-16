import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EtchColors {
  // Sunset / brand palette from notes: orange on top, blue under gradient, blue bg + white bold intro/logo theme.
  static const orange = Color(0xFFFF8A3D);
  static const orangeDeep = Color(0xFFF36A2E);
  static const amber = Color(0xFFFFB36B);
  static const blue = Color(0xFF2F7FD8);
  static const blueDeep = Color(0xFF1E5FAF);
  static const ink = Color(0xFF1F2430);
  static const muted = Color(0xFF7A8494);
  static const bg = Color(0xFFF5F7FB);
  static const surface = Colors.white;
  static const line = Color(0xFFE7EAF0);
  static const green = Color(0xFF35B07A);
  static const bubbleOwn = Color(0xFFDCEEFF);
  static const bubbleOther = Colors.white;
}

class EtchGradients {
  static const sunset = LinearGradient(
    colors: [Color(0xFFFFA45A), Color(0xFFFF7A45), Color(0xFF5A8FE6), Color(0xFF2E6FC7)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.32, 0.72, 1.0],
  );

  static const sunsetSoft = LinearGradient(
    colors: [Color(0xFFFFC48F), Color(0xFFFF9A6A), Color(0xFF7DA8E8)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const blueBrand = LinearGradient(
    colors: [Color(0xFF3A8AE6), Color(0xFF1E63B8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class EtchTheme {
  static ThemeData get light {
    final base = ThemeData(useMaterial3: true, scaffoldBackgroundColor: EtchColors.bg);
    final text = GoogleFonts.manropeTextTheme(base.textTheme).apply(
      bodyColor: EtchColors.ink,
      displayColor: EtchColors.ink,
    );
    return base.copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: EtchColors.blue,
        primary: EtchColors.blue,
        secondary: EtchColors.orange,
        surface: EtchColors.surface,
        onSurface: EtchColors.ink,
      ),
      textTheme: text.copyWith(
        headlineLarge: GoogleFonts.manrope(fontSize: 34, fontWeight: FontWeight.w800, color: EtchColors.ink, height: 1.1),
        headlineMedium: GoogleFonts.manrope(fontSize: 28, fontWeight: FontWeight.w800, color: EtchColors.ink, height: 1.15),
        titleLarge: GoogleFonts.manrope(fontSize: 20, fontWeight: FontWeight.w800, color: EtchColors.ink),
        titleMedium: GoogleFonts.manrope(fontSize: 16, fontWeight: FontWeight.w700, color: EtchColors.ink),
        bodyMedium: GoogleFonts.manrope(fontSize: 14, color: EtchColors.muted, height: 1.5),
        bodyLarge: GoogleFonts.manrope(fontSize: 16, color: EtchColors.muted, height: 1.5),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: EtchColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        hintStyle: const TextStyle(color: Color(0xFFA0A8B5)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: EtchColors.line)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: EtchColors.line)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: EtchColors.blue, width: 1.4)),
      ),
    );
  }
}
