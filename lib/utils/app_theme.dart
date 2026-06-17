import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Playful brand colors
  static const Color primaryPurple = Color(0xFF7E57C2);
  static const Color primaryPink = Color(0xFFEC407A);
  static const Color accentOrange = Color(0xFFFFB74D);
  static const Color accentCyan = Color(0xFF26C6DA);
  
  static const Color bgSoftBlue = Color(0xFFEEF5FC);
  static const Color cardBg = Colors.white;
  static const Color textDark = Color(0xFF2D3748);
  static const Color textLight = Colors.white;

  // Cheerful gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryPurple, primaryPink],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [accentCyan, primaryPurple],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient correctGradient = LinearGradient(
    colors: [Color(0xFF4CAF50), Color(0xFF00E676)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient incorrectGradient = LinearGradient(
    colors: [Color(0xFFE53935), Color(0xFFFF8A80)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryPurple,
        primary: primaryPurple,
        secondary: accentOrange,
        tertiary: primaryPink,
        background: bgSoftBlue,
        surface: cardBg,
      ),
      scaffoldBackgroundColor: bgSoftBlue,
      cardTheme: CardThemeData(
        color: cardBg,
        elevation: 8,
        shadowColor: primaryPurple.withOpacity(0.12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
        ),
      ),
      textTheme: GoogleFonts.outfitTextTheme(
        const TextTheme(
          titleLarge: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: textDark,
            height: 1.2,
          ),
          bodyLarge: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: textDark,
            height: 1.6,
          ),
          labelLarge: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textLight,
          ),
        ),
      ),
    );
  }
}
