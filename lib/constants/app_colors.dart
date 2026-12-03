import 'package:flutter/material.dart';

/// Palette shared with the Figma design.
class AppColors {
  static const Color deep = Color(0xFF0B3C49);
  static const Color aqua = Color(0xFF1FA2B3);
  static const Color amber = Color(0xFFF4A300);
  static const Color green = Color(0xFF2E7D5B);
  static const Color red = Color(0xFFD9534F);
  static const Color soft = Color(0xFFEAF4F5);
  static const Color ink = Color(0xFF10252B);
  static const Color mute = Color(0xFF4F6B73);

  /// `level` is one of low | medium | high (API values).
  static Color forLevel(String level) {
    switch (level) {
      case 'high':
        return red;
      case 'medium':
        return amber;
      default:
        return green;
    }
  }
}
