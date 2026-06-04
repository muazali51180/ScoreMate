import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'colors.dart';

/// Premium Material 3 monochrome theme configuration for ScoreMate.
abstract final class AppTheme {
  static const double cardRadius = 20;
  static const double buttonRadius = 24; // pill-shaped
  static const double minTapTarget = 48;
  static const double scoreButtonSize = 56;
  static const double cricketScoreButtonSize = 72;

  static const List<FontFeature> tabularFigures = [
    FontFeature.tabularFigures(),
  ];

  static ColorScheme get _lightScheme => const ColorScheme(
        brightness: Brightness.light,
        primary: AppColors.primary,
        onPrimary: AppColors.white,
        secondary: AppColors.textSecondaryLight,
        onSecondary: AppColors.white,
        surface: AppColors.surfaceLight,
        onSurface: AppColors.textPrimaryLight,
        error: AppColors.error,
        onError: AppColors.white,
        outline: AppColors.borderLight,
      );

  static ColorScheme get _darkScheme => const ColorScheme(
        brightness: Brightness.dark,
        primary: AppColors.white,
        onPrimary: AppColors.black,
        secondary: AppColors.textSecondaryDark,
        onSecondary: AppColors.black,
        surface: AppColors.surfaceDark,
        onSurface: AppColors.textPrimaryDark,
        error: AppColors.textSecondaryDark,
        onError: AppColors.black,
        outline: AppColors.borderDark,
      );

  /// Light theme — white background, black text.
  static ThemeData light({double fontScale = 1.0}) {
    final scheme = _lightScheme;
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      cardTheme: CardThemeData(
        elevation: 0, // Flat with subtle borders is premium
        color: AppColors.cardLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
          side: const BorderSide(color: AppColors.borderLight, width: 1),
        ),
      ),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: Colors.transparent,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          minimumSize: const Size(minTapTarget, minTapTarget),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(buttonRadius),
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          minimumSize: const Size(minTapTarget, minTapTarget),
          elevation: 2,
          shadowColor: AppColors.black.withValues(alpha: 0.1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(buttonRadius),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.onSurface,
          side: BorderSide(color: scheme.outline),
          minimumSize: const Size(minTapTarget, minTapTarget),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(buttonRadius),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: scheme.onSurface,
          minimumSize: const Size(minTapTarget, minTapTarget),
        ),
      ),
      dividerTheme: DividerThemeData(color: scheme.outline, thickness: 1),
      textTheme: _textTheme(Brightness.light, fontScale),
      extensions: [ScoreDisplayThemeExtension(fontScale: fontScale)],
    );
  }

  /// Dark theme — black background, white text.
  static ThemeData dark({double fontScale = 1.0}) {
    final scheme = _darkScheme;
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      cardTheme: CardThemeData(
        elevation: 0,
        color: AppColors.cardDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
          side: const BorderSide(color: AppColors.borderDark, width: 1),
        ),
      ),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: Colors.transparent,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          minimumSize: const Size(minTapTarget, minTapTarget),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(buttonRadius),
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          minimumSize: const Size(minTapTarget, minTapTarget),
          elevation: 4,
          shadowColor: AppColors.black.withValues(alpha: 0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(buttonRadius),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.onSurface,
          side: BorderSide(color: scheme.outline),
          minimumSize: const Size(minTapTarget, minTapTarget),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(buttonRadius),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: scheme.onSurface,
          minimumSize: const Size(minTapTarget, minTapTarget),
        ),
      ),
      dividerTheme: DividerThemeData(color: scheme.outline, thickness: 1),
      textTheme: _textTheme(Brightness.dark, fontScale),
      extensions: [ScoreDisplayThemeExtension(fontScale: fontScale)],
    );
  }

  static TextTheme _textTheme(Brightness brightness, double fontScale) {
    final color = brightness == Brightness.dark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
        
    final baseTextTheme = GoogleFonts.interTextTheme();
    
    return baseTextTheme.copyWith(
      bodySmall: baseTextTheme.bodySmall?.copyWith(
        fontSize: 14 * fontScale,
        color: color,
        letterSpacing: 0.2,
      ),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(
        fontSize: 16 * fontScale,
        color: color,
        letterSpacing: 0.1,
      ),
      bodyLarge: baseTextTheme.bodyLarge?.copyWith(
        fontSize: 18 * fontScale,
        color: color,
        letterSpacing: 0,
      ),
      titleMedium: baseTextTheme.titleMedium?.copyWith(
        fontSize: 18 * fontScale,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: baseTextTheme.titleLarge?.copyWith(
        fontSize: 24 * fontScale,
        color: color,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
      ),
      headlineMedium: baseTextTheme.headlineMedium?.copyWith(
        fontSize: 32 * fontScale,
        fontWeight: FontWeight.w800,
        color: color,
        letterSpacing: -1,
        fontFeatures: tabularFigures,
      ),
      displayMedium: baseTextTheme.displayMedium?.copyWith(
        fontSize: 56 * fontScale,
        fontWeight: FontWeight.w800,
        color: color,
        letterSpacing: -2,
        fontFeatures: tabularFigures,
      ),
    );
  }
}

/// Theme extension for score display sizing.
class ScoreDisplayThemeExtension extends ThemeExtension<ScoreDisplayThemeExtension> {
  const ScoreDisplayThemeExtension({required this.fontScale});

  final double fontScale;

  double get scoreFontSize => 56 * fontScale;

  @override
  ScoreDisplayThemeExtension copyWith({double? fontScale}) {
    return ScoreDisplayThemeExtension(fontScale: fontScale ?? this.fontScale);
  }

  @override
  ScoreDisplayThemeExtension lerp(
    covariant ThemeExtension<ScoreDisplayThemeExtension>? other,
    double t,
  ) {
    if (other is! ScoreDisplayThemeExtension) return this;
    return ScoreDisplayThemeExtension(
      fontScale: fontScale + (other.fontScale - fontScale) * t,
    );
  }
}
