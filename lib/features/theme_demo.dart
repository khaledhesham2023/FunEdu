import 'package:funedu/core/theme/app_colors.dart';
import 'package:funedu/core/theme/game_colors.dart';
import 'package:funedu/core/theme/styles/app_radius.dart';
import 'package:funedu/core/theme/styles/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class ThemeDemo extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final game = context.gameColors;
    return Scaffold(
      appBar: AppBar(title: const Text('FunEdu')),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          Text('Color Scheme', style: text.titleLarge),
          AppSpacing.gapV8,
          Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              children: [
                _ColorSwatch(name: 'primary', color: colors.primary),
                _ColorSwatch(name: 'onPrimary', color: colors.onPrimary),
                _ColorSwatch(name: 'secondary', color: colors.secondary),
                _ColorSwatch(name: 'tertiary', color: colors.tertiary),
                _ColorSwatch(name: 'error', color: colors.error),
                _ColorSwatch(name: 'surface', color: colors.surface),
                _ColorSwatch(name: 'onSurface', color: colors.onSurface),
                _ColorSwatch(
                    name: 'onSurface',
                    color: colors.surfaceContainerHighest),
                _ColorSwatch(name: 'outline', color: colors.outline)
              ]),
          AppSpacing.gapV8,
          Text('Game Color Scheme', style: text.titleLarge),
          AppSpacing.gapV8,
          Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              children: [
                _ColorSwatch(name: 'success', color: game.success),
                _ColorSwatch(name: 'success-shadow', color: game.successShadow),
                _ColorSwatch(name: 'error', color: game.error),
                _ColorSwatch(name: 'coin', color: game.coin),
                _ColorSwatch(name: 'gem', color: game.gem),
                _ColorSwatch(name: 'heart', color: game.heart),
                _ColorSwatch(name: 'streak', color: game.streak),
                _ColorSwatch(
                    name: 'tile',
                    color: game.tile),
                _ColorSwatch(name: 'tile-shadow', color: game.tileShadow)
              ]),
        ],
      ),
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  const new({required this.name, required this.color});

  final String name;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: color,
            borderRadius: AppRadius.mdAll,
          ),
        ),
        AppSpacing.gapV8,
        Text(name, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }
}
