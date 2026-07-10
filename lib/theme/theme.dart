import 'package:flutter/material.dart';

// Light Mode Colors - Navy Blue Theme
const Color lightPrimary = Color(0xFF1A5F7A);
const Color lightBackground = Color(0xFFF0F8FF);
const Color lightSurface = Color(0xFFD6E8F7);
const Color lightAccent = Color(0xFF0D47A1);
const Color lightText = Color(0xFF002244);

// Dark Mode Colors - Navy Blue Theme
const Color darkPrimary = Color(0xFF0D47A1);
const Color darkBackground = Color(0xFF0A1929);
const Color darkSurface = Color(0xFF132F4C);
const Color darkAccent = Color(0xFF64B5F6);
const Color darkText = Color(0xFFBBDEFB);
ThemeData lightMode = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    surface: lightBackground,
    primary: lightPrimary,
    secondary: lightAccent,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: lightPrimary,
    foregroundColor: Colors.white,
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: lightText),
    bodyMedium: TextStyle(color: Colors.black87),
  ),
);

ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    surface: darkBackground,
    primary: darkPrimary,
    secondary: darkAccent,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: darkPrimary,
    foregroundColor: Colors.white,
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: darkText),
    bodyMedium: TextStyle(color: Colors.white70),
  ),
);
