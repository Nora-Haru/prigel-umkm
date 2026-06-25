import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PrigelTheme {
  static const Color primaryBlue = Color(0xFF1565C0); 
  static const Color accentOrange = Color(0xFFFFA726); 
  static const Color background = Color(0xFFF5F7FA);

  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      primaryColor: primaryBlue,
      colorScheme: ColorScheme.fromSeed(seedColor: primaryBlue, secondary: accentOrange),
      textTheme: GoogleFonts.poppinsTextTheme(),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
    );
  }
}