import 'package:funedu/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

@immutable
class GameColors extends ThemeExtension<GameColors> {
  const new({
    required this.success,
    required this.successShadow,
    required this.error,
    required this.errorShadow,
    required this.coin,
    required this.gem,
    required this.heart,
    required this.streak,
    required this.tile,
    required this.tileShadow,
    required this.backgroundGradient,
  });

  final Color success;
  final Color successShadow;
  final Color error;
  final Color errorShadow;
  final Color coin;
  final Color gem;
  final Color heart;
  final Color streak;
  final Color tile;
  final Color tileShadow;
  final Gradient backgroundGradient;

  static const GameColors light = GameColors(
    success: AppColors.success,
    successShadow: AppColors.successDark,
    error: AppColors.error,
    errorShadow: AppColors.errorDark,
    coin: AppColors.coin,
    gem: AppColors.gem,
    heart: AppColors.heart,
    streak: AppColors.streak,
    tile: AppColors.purple,
    tileShadow: AppColors.purpleDark,
    backgroundGradient: AppColors.skyGradient,
  );

  static const GameColors dark = GameColors(
    success: AppColors.success,
    successShadow: AppColors.successDark,
    error: AppColors.error,
    errorShadow: AppColors.errorDark,
    coin: AppColors.coin,
    gem: AppColors.gem,
    heart: AppColors.heart,
    streak: AppColors.streak,
    tile: AppColors.secondary,
    tileShadow: AppColors.secondaryDark,
    backgroundGradient: AppColors.nightGradient,
  );

  @override
  GameColors copyWith({
    Color? success,
    Color? successShadow,
    Color? error,
    Color? errorShadow,
    Color? coin,
    Color? gem,
    Color? heart,
    Color? streak,
    Color? tile,
    Color? tileShadow,
    Gradient? backgroundGradient,
  }) {
    return GameColors(
      success: success ?? this.success,
      successShadow: successShadow ?? this.successShadow,
      error: error ?? this.error,
      errorShadow: errorShadow ?? this.errorShadow,
      coin: coin ?? this.coin,
      gem: gem ?? this.gem,
      heart: heart ?? this.heart,
      streak: streak ?? this.streak,
      tile: tile ?? this.tile,
      tileShadow: tileShadow ?? this.tileShadow,
      backgroundGradient: backgroundGradient ?? this.backgroundGradient,
    );
  }

  @override
  GameColors lerp(GameColors? other,
      double t,) {
    if (other == null) return this;
    return GameColors(
        success: Color.lerp(success, other.success, t)!,
        successShadow: Color.lerp(successShadow, other.successShadow, t)!,
        error: Color.lerp(error, other.error, t)!,
        errorShadow: Color.lerp(errorShadow, other.errorShadow, t)!,
        coin: Color.lerp(coin, other.coin, t)!,
        gem: Color.lerp(gem, other.gem, t)!,
        heart: Color.lerp(heart,other.heart,t)!,
        streak: Color.lerp(streak, other.streak, t)!,
        tile: Color.lerp(tile, other.tile, t)!,
        tileShadow: Color.lerp(tileShadow, other.tileShadow, t)!,
        backgroundGradient: Gradient.lerp(
            backgroundGradient, other.backgroundGradient, t
        )!
    );
  }
}

extension GameColorsX on BuildContext {
  GameColors get gameColors => Theme.of(this).extension<GameColors>()!;
}
