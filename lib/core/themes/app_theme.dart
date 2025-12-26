import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Define our custom colors
  static const Color darkNavy = Color(0xFF001220);
  static const Color lingoGreen = Color(0xFF76BA1B);
  static const Color actionTeal = Color(0xFF00A896);

  static ThemeData get darkTheme {
    final baseDark = ThemeData.dark(useMaterial3: true);

    return baseDark.copyWith(
      scaffoldBackgroundColor: darkNavy,
      colorScheme: const ColorScheme.dark(
        primary: lingoGreen,
        secondary: actionTeal,
        surface: Color(0xFF001C30),
      ),
      textTheme: GoogleFonts.poppinsTextTheme(
        baseDark.textTheme,
      ).copyWith(
        displayLarge: GoogleFonts.poppins(
          fontSize: 42,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        headlineMedium: GoogleFonts.poppins(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        bodyLarge: GoogleFonts.poppins(
          fontSize: 18,
          color: Colors.white70,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: actionTeal,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 56),
          textStyle: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }
}
