import 'package:funedu/core/theme/app_colors.dart';
import 'package:funedu/core/theme/game_colors.dart';
import 'package:funedu/core/widgets/chunky_button.dart';
import 'package:material_ui/material_ui.dart';

enum OptionState { idle, correct, wrong, selected }

class OptionTile extends StatelessWidget {
  const new({
    required this.text,
    this.state = OptionState.idle,
    this.onTap,
    super.key,
  });

  final String text;
  final OptionState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final game = context.gameColors;
    final (bg, shadow) = switch (state) {
      OptionState.idle => (game.tile, game.tileShadow),
      OptionState.correct => (game.success, game.successShadow),
      OptionState.selected => (AppColors.secondary, AppColors.secondaryDark),
      OptionState.wrong => (game.error, game.errorShadow),
    };
    return ChunkyButton(
      color: bg,
      shadowColor: shadow,
      width: double.infinity,
      label: Text(
        text,
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(color: AppColors.white),
      ),
      onTap: onTap,
    );
  }
}
