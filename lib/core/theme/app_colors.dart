import 'package:flutter/material.dart';

/// Color palette for WiFi Scout.
/// Dark-first design: deep navy background, electric blue accent,
/// with signal-strength semantic colors.
abstract class AppColors {
  // Brand
  static const primary = Color(0xFF2196F3); // Electric blue
  static const primaryDark = Color(0xFF0D47A1);
  static const surface = Color(0xFF1A1F36); // Deep navy
  static const background = Color(0xFF0F1323);
  static const card = Color(0xFF242A45);

  // Signal strength semantics — used everywhere RSSI is displayed
  static const signalExcellent = Color(0xFF4CAF50); // >= -50 dBm
  static const signalGood = Color(0xFF8BC34A); // -51 to -60
  static const signalFair = Color(0xFFFFC107); // -61 to -70
  static const signalWeak = Color(0xFFFF5722); // -71 to -80
  static const signalDead = Color(0xFFF44336); // < -80

  // Bands
  static const band24 = Color(0xFF7C4DFF);
  static const band5 = Color(0xFF00BCD4);
  static const band6 = Color(0xFF00E676);

  // Text
  static const onSurface = Color(0xFFE8EAF6);
  static const onSurface2 = Color(0xFF9FA8DA);
  static const divider = Color(0xFF2E3566);
}
