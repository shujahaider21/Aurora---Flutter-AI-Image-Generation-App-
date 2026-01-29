import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Dark Neon Theme
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF050505),
    primaryColor: const Color(0xFF00F0FF), // Neon Cyan
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF00F0FF),
      secondary: Color(0xFFBC13FE), // Neon Purple
      surface: Color(0xFF121212),
    ),
    textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
    useMaterial3: true,
  );

  // Light Neon Theme
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF0F0F0),
    primaryColor: const Color(0xFF008080), // Teal
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF008080),
      secondary: Color(0xFF800080),
      surface: Color(0xFFFFFFFF),
    ),
    textTheme: GoogleFonts.poppinsTextTheme(ThemeData.light().textTheme),
    useMaterial3: true,
  );
}
