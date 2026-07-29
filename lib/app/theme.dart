import 'package:flutter/material.dart';

/// CineScope dark theme — Amber primary, charcoal background.
final ThemeData cineScopeTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF121212),
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFFF5A623),
    surface: Color(0xFF1E1E1E),
    onSurface: Color(0xFFF5F5F5),
    onSurfaceVariant: Color(0xFF9E9E9E),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF1E1E1E),
    foregroundColor: Color(0xFFF5F5F5),
    elevation: 0,
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Color(0xFFF5F5F5)),
    bodyMedium: TextStyle(color: Color(0xFFF5F5F5)),
    bodySmall: TextStyle(color: Color(0xFF9E9E9E)),
    titleLarge: TextStyle(color: Color(0xFFF5F5F5)),
    titleMedium: TextStyle(color: Color(0xFFF5F5F5)),
    labelLarge: TextStyle(color: Color(0xFF9E9E9E)),
  ),
  useMaterial3: true,
);
