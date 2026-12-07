import 'package:funedu/core/theme/app_colors.dart';
import 'package:funedu/core/theme/app_text_styles.dart';
import 'package:funedu/core/theme/game_colors.dart';
import 'package:funedu/core/theme/styles/app_radius.dart';
import 'package:funedu/core/theme/styles/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  
  static ThemeData get light => _build(
      scaffoldBgColor: AppColors.sky100,
      scheme: const ColorScheme(
        brightness: Brightness.light,
        primary: AppColors.primary,
        onPrimary: AppColors.white,
        secondary: AppColors.secondary,
        onSecondary: AppColors.white,
        tertiary: AppColors.accent,
        onTertiary: AppColors.navy900,
        error: AppColors.error,
        onError: AppColors.white,
        surface: AppColors.white,
        onSurface: AppColors.navy900,
        surfaceContainerHighest: AppColors.grey100,
        outline: AppColors.grey300,
      ),
      game: GameColors.light
  );

  static ThemeData get dark => _build(
      scaffoldBgColor: AppColors.navy900,
      scheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: AppColors.primary,
        onPrimary: AppColors.white,
        secondary: AppColors.secondary,
        onSecondary: AppColors.white,
        tertiary: AppColors.accent,
        onTertiary: AppColors.navy900,
        error: AppColors.error,
        onError: AppColors.white,
        surface: AppColors.navy800,
        onSurface: AppColors.white,
        surfaceContainerHighest: AppColors.navy700,
        outline: AppColors.grey700,
      ),
      game: GameColors.dark
  );
  
  static ThemeData _build({
    required GameColors game,
    required ColorScheme scheme,
    required Color scaffoldBgColor
  }
      ) {
    final textTheme = AppTextStyles.textTheme.apply(
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    );

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: scaffoldBgColor,
      colorScheme: scheme,
      textTheme: textTheme,
      extensions: [game],
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.headlineSmall,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          minimumSize: const Size.fromHeight(52),
          shape: const RoundedRectangleBorder(
            borderRadius: AppRadius.pillAll
          ),
          textStyle: AppTextStyles.labelLarge,
          elevation: 0
        )
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.onSurface,
          textStyle: AppTextStyles.labelLarge.copyWith(
            decoration: TextDecoration.underline
          )
        )
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.secondary,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md
        ),
        hintStyle: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.white.withValues(alpha: 0.7),
        ),
        border: const OutlineInputBorder(
          borderRadius: AppRadius.mdAll,
          borderSide: BorderSide.none
        ),
      ),
      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.lgAll),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: scheme.surface,
        selectedItemColor: scheme.tertiary,
        unselectedItemColor: AppColors.grey500,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: false
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: scheme.surfaceContainerHighest
      )
    );
  }
}
