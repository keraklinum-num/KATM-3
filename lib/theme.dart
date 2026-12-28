import 'package:flutter/material.dart';
import 'constants/strings.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF2F78C9);
  static const Color primaryDark = Color(0xFF1E66B3);
  static const Color background = Color(0xFFF2F6FB);
  static const Color card = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF14213D);
  static const Color textSecondary = Color(0xFF6B7A90);
  static const Color divider = Color(0xFFE6ECF2);
  static const Color inputFill = Color(0xFFF5F8FC);
  static const Color onlineBadgeBg = Color(0xFFE6F7EE);
  static const Color onlineBadgeText = Color(0xFF16A34A);

  // Skoring ranglari
  static const Color scoreBad = Color(0xFFE53935);
  static const Color scoreFair = Color(0xFFFB8C00);
  static const Color scoreAverage = Color(0xFFFFB300);
  static const Color scoreGood = Color(0xFF9CCC2B);
  static const Color scoreExcellent = Color(0xFF22C55E);

  static const List<Color> scoreBands = [
    scoreBad,
    scoreFair,
    scoreAverage,
    scoreGood,
    scoreExcellent,
  ];
}

class ScoreBandInfo {
  final String labelUpper;
  final String labelTitle;
  final Color color;
  final int min;
  final int max;

  const ScoreBandInfo({
    required this.labelUpper,
    required this.labelTitle,
    required this.color,
    required this.min,
    required this.max,
  });
}

class AppScoreBands {
  AppScoreBands._();

  static const List<ScoreBandInfo> all = [
    ScoreBandInfo(
      labelUpper: AppStrings.scoreBad,
      labelTitle: AppStrings.scoreBadTitle,
      color: AppColors.scoreBad,
      min: 0,
      max: 100,
    ),
    ScoreBandInfo(
      labelUpper: AppStrings.scoreFair,
      labelTitle: AppStrings.scoreFairTitle,
      color: AppColors.scoreFair,
      min: 101,
      max: 200,
    ),
    ScoreBandInfo(
      labelUpper: AppStrings.scoreAverage,
      labelTitle: AppStrings.scoreAverageTitle,
      color: AppColors.scoreAverage,
      min: 201,
      max: 300,
    ),
    ScoreBandInfo(
      labelUpper: AppStrings.scoreGood,
      labelTitle: AppStrings.scoreGoodTitle,
      color: AppColors.scoreGood,
      min: 301,
      max: 400,
    ),
    ScoreBandInfo(
      labelUpper: AppStrings.scoreExcellent,
      labelTitle: AppStrings.scoreExcellentTitle,
      color: AppColors.scoreExcellent,
      min: 401,
      max: 500,
    ),
  ];

  static ScoreBandInfo byScore(int score) {
    for (final band in all) {
      if (score >= band.min && score <= band.max) {
        return band;
      }
    }
    return score < 0 ? all.first : all.last;
  }
}

class AppDecorations {
  AppDecorations._();

  static const double cardRadius = 22;

  static BoxDecoration card({double radius = cardRadius, Color? color}) {
    return BoxDecoration(
      color: color ?? AppColors.card,
      borderRadius: BorderRadius.circular(radius),
      boxShadow: [
        BoxShadow(
          color: AppColors.primary.withAlpha(18),
          blurRadius: 18,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }

  static BoxDecoration softTile({double radius = 16}) {
    return BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: AppColors.divider),
    );
  }
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
      primary: AppColors.primary,
      secondary: AppColors.primaryDark,
      surface: AppColors.card,
      error: AppColors.scoreBad,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryDark,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 1.3),
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.card,
        hintStyle: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.4),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
        space: 1,
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        titleSmall: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        bodyLarge: TextStyle(
          fontSize: 15,
          color: AppColors.textPrimary,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: AppColors.textPrimary,
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          color: AppColors.textSecondary,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        labelSmall: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}
