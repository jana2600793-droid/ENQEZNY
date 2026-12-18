import 'package:flutter/material.dart';

const red = Color(0xFFD32F2F); // medical red: emergencies
const teal = Color(0xFF00897B); // teal: trust / navigation

ThemeData buildTheme(Brightness b) {
  final dark = b == Brightness.dark;
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: teal, brightness: b, error: red),
    scaffoldBackgroundColor: dark ? const Color(0xFF0F1716) : Colors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: dark ? const Color(0xFF0F1716) : Colors.white,
      elevation: 0,
      centerTitle: true,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(64, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
  );
}
