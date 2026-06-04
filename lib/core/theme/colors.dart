import 'package:flutter/material.dart';

/// Monochrome black & white palette for ScoreMate.
abstract final class AppColors {
  static const Color primary = Color(0xFF000000);
  static const Color secondary = Color(0xFFFFFFFF);
  static const Color error = Color(0xFF757575);
  static const Color dashboardBackground = Color(0xFF000000);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF000000);
  static const Color cardLight = Color(0xFFFAFAFA);
  static const Color cardDark = Color(0xFF0A0A0A);
  static const Color cardLightElevated = Color(0xFFFFFFFF);
  static const Color cardDarkElevated = Color(0xFF141414);
  static const Color textPrimaryLight = Color(0xFF111111);
  static const Color textPrimaryDark = Color(0xFFEEEEEE);
  static const Color textSecondaryLight = Color(0xFF666666);
  static const Color textSecondaryDark = Color(0xFFAAAAAA);
  static const Color success = Color(0xFFE0E0E0);
  static const Color warning = Color(0xFF9E9E9E);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color borderLight = Color(0xFFEAEAEA);
  static const Color borderDark = Color(0xFF222222);

  /// Grayscale presets for team color picker.
  static const List<Color> teamPresets = [
    Color(0xFF000000),
    Color(0xFF212121),
    Color(0xFF424242),
    Color(0xFF616161),
    Color(0xFF757575),
    Color(0xFF9E9E9E),
    Color(0xFFBDBDBD),
    Color(0xFFE0E0E0),
    Color(0xFFF5F5F5),
    Color(0xFFFFFFFF),
  ];
}
