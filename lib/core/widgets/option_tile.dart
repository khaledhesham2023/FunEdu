import 'package:funedu/core/theme/app_colors.dart';
import 'package:funedu/core/theme/game_colors.dart';
import 'package:material_ui/material_ui.dart';

enum OptionState { idle, correct, wrong, selected }

class OptionTile extends StatelessWidget {
  const new ({
    required this.text,
    this.state = OptionState.idle,
    this.onTap, super.key
  });

  final String text;
  final OptionState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final game = context.gameColors;
    final (Color _, Color _) = switch(state){
      OptionState.idle => (game.tile, game.tileShadow),
      OptionState.correct => (game.success, game.successShadow),
      OptionState.selected => (AppColors.secondary, AppColors.secondaryDark),
      OptionState.wrong => (game.error, game.errorShadow)
    };
    return const Placeholder();
  }
}
