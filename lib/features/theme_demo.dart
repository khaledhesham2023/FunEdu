import 'package:funedu/core/theme/app_colors.dart';
import 'package:funedu/core/theme/game_colors.dart';
import 'package:funedu/core/theme/styles/app_radius.dart';
import 'package:funedu/core/theme/styles/app_spacing.dart';
import 'package:funedu/core/widgets/chunky_button.dart';
import 'package:funedu/core/widgets/lesson_progress_bar.dart';
import 'package:funedu/features/widget_gallery.dart';
import 'package:logger/logger.dart';
import 'package:material_ui/material_ui.dart';

class ThemeDemo extends StatelessWidget {
  const new({required this.onToggleTheme, super.key});

  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final game = context.gameColors;
    final styles = <(String, TextStyle?)>[
      ('displayLarge', text.displayLarge),
      ('displayMedium', text.displayMedium),
      ('headlineLarge', text.headlineLarge),
      ('headlineMedium', text.headlineMedium),
      ('headlineSmall', text.headlineSmall),
      ('titleLarge', text.titleLarge),
      ('titleMedium', text.titleMedium),
      ('titleSmall', text.titleSmall),
      ('bodyLarge', text.bodyLarge),
      ('bodyMedium', text.bodyMedium),
      ('bodySmall', text.bodySmall),
      ('labelLarge', text.labelLarge),
      ('labelMedium', text.labelMedium),
      ('labelSmall', text.labelSmall),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('FunEdu'), actions: [
        IconButton(
          tooltip: 'Toggle theme',
            onPressed: onToggleTheme,
            icon: Icon(
                Theme.of(context).brightness == Brightness.dark
                    ? Icons.light_mode : Icons.dark_mode)
        ),
        IconButton(
            tooltip: 'Widget gallery',
            onPressed: (){
          Navigator.of(context).push(
              MaterialPageRoute<void>(
                  builder: (context) => const WidgetGallery()
          ));
        }, icon: const Icon(Icons.widgets))
      ],),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          Text('Phone: ${MediaQuery.platformBrightnessOf(context).name} | App:'
              ' ${Theme.of(context).brightness.name}'),
          AppSpacing.gapV8,
          Text('Color Scheme', style: text.titleLarge),
          AppSpacing.gapV8,
          Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              children: [
                _ColorSwatch(
                  name: 'primary',
                  color: colors.primary,
                ),
                _ColorSwatch(
                  name: 'onPrimary',
                  color: colors.onPrimary,
                ),
                _ColorSwatch(
                  name: 'secondary',
                  color: colors.secondary,
                ),
                _ColorSwatch(
                  name: 'tertiary',
                  color: colors.tertiary,
                ),
                _ColorSwatch(
                  name: 'error',
                  color: colors.error,
                ),
                _ColorSwatch(
                  name: 'surface',
                  color: colors.surface,
                ),
                _ColorSwatch(
                  name: 'onSurface',
                  color: colors.onSurface,
                ),
                _ColorSwatch(
                  name: 'surfaceContainerHighest',
                  color: colors.surfaceContainerHighest,
                ),
                _ColorSwatch(name: 'outline',
                  color: colors.outline,
                )
              ]),
          AppSpacing.gapV8,
          Text('Game Color Scheme', style: text.titleLarge),
          AppSpacing.gapV8,
          Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              children: [
                _ColorSwatch(
                    name: 'success',
                    color: game.success,
                ),
                _ColorSwatch(
                    name: 'success-shadow',
                    color: game.successShadow,
                ),
                _ColorSwatch(
                    name: 'error',
                    color: game.error,
                ),
                _ColorSwatch(
                    name: 'errorShadow',
                    color: game.errorShadow,
                ),
                _ColorSwatch(
                    name: 'coin',
                    color: game.coin,
                ),
                _ColorSwatch(
                    name: 'gem',
                    color: game.gem,
                ),
                _ColorSwatch(
                  name: 'heart',
                  color: game.heart,
                ),
                _ColorSwatch(
                  name: 'streak',
                  color: game.streak,
                ),
                _ColorSwatch(
                    name: 'tile',
                  color: game.tile,
                ),
                _ColorSwatch(
                  name: 'tile-shadow',
                  color: game.tileShadow,
                ),
                _ColorSwatch(name: 'backgroundGradient',
                    gradient: game.backgroundGradient)
              ]),
          AppSpacing.gapV8,
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Text Styles', style: text.titleLarge),
                AppSpacing.gapV8,
                for(final (name, style) in styles) Padding(
                  padding: const EdgeInsetsGeometry.only(bottom: AppSpacing.sm),
                  child: Row(children: [
                    Text('$name ${style?.fontSize} : '),
                    Text('lorem ipsum dolor sit amet',
                        style: style),
                  ],
                  ),
                ),
                AppSpacing.gapV8,
              ],),
          ),
          const ChunkyButton(
              label: Text('Click me!', style:
              TextStyle(color: AppColors.white),),
              onTap: _onTapping,
              color: AppColors.primary,
              shadowColor: AppColors.primaryDark,
              width: double.infinity),
          AppSpacing.gapV8,
          LessonProgressBar(
              height: 20,
              color: context.gameColors.success,
              value: 0.6),
          AppSpacing.gapV8
        ],
      ),
    );
  }
}

void _onTapping(){
  Logger().d('Button clicked');
}

class _ColorSwatch extends StatelessWidget {
  const new({required this.name, this.color, this.gradient}) :
        assert(
        (color == null || gradient == null),
        'Color Swatch only accepts either color or gradient'
        );

  final String name;
  final Color? color;
  final Gradient? gradient;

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
            gradient: gradient,
            borderRadius: AppRadius.mdAll,
          ),
        ),
        AppSpacing.gapV8,
        Text(name, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }
}
