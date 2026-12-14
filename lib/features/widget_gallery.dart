import 'package:funedu/core/theme/app_colors.dart';
import 'package:funedu/core/theme/styles/app_spacing.dart';
import 'package:funedu/core/widgets/chunky_button.dart';
import 'package:funedu/core/widgets/game_top_bar.dart';
import 'package:funedu/core/widgets/lesson_progress_bar.dart';
import 'package:funedu/core/widgets/option_tile.dart';
import 'package:material_ui/material_ui.dart';

class WidgetGallery extends StatefulWidget {
  const new({super.key});

  @override
  State<WidgetGallery> createState() => _WidgetGalleryState();
}

class _WidgetGalleryState extends State<WidgetGallery> {
  double _progress = 0.3;
  int? _selected;
  var _hearts = 5;
  final answers = ['Gracias', 'Adios', 'Hola'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GameTopBar(hearts: _hearts, streak: 12, gems: 450),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          Text(
            'Disabled Button',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          AppSpacing.gapV8,
          const ChunkyButton(
            label: Text('Disabled Button'),
            color: AppColors.primary,
            shadowColor: AppColors.primaryDark,
          ),
          AppSpacing.gapV8,
          Text('Progress Bar', style: Theme.of(context).textTheme.titleLarge),
          AppSpacing.gapV8,
          LessonProgressBar(value: _progress, color: AppColors.success),
          AppSpacing.gapV8,
          Text('Option Tiles',style: Theme.of(context).textTheme.titleLarge,),
          AppSpacing.gapV8,
          for(final s in OptionState.values)...[
            OptionTile(text: s.name, state: s,),
            AppSpacing.gapV8
          ],
          Text('Buttons', style: Theme.of(context).textTheme.titleLarge),
          AppSpacing.gapV8,
          Row(
            children: [
              ChunkyButton(
                label: const Text('+'),
                onTap: () => setState(() {
                  _progress = (_progress + 0.1).clamp(0, 1);
                }),
                color: AppColors.primary,
                shadowColor: AppColors.primaryDark,
              ),
              AppSpacing.gapH8,
              ChunkyButton(
                label: const Text('-'),
                onTap: () => setState(() {
                  _progress = (_progress - 0.1).clamp(0, 1);
                }),
                color: AppColors.primary,
                shadowColor: AppColors.primaryDark,
              ),
            ],
          ),
          AppSpacing.gapV8,
          Text('Tap to answer',
            style: Theme.of(context).textTheme.titleMedium,),
          AppSpacing.gapV8,
          Column(
            children: [
              for (int i = 0; i <= answers.length - 1; i++)...[
                    OptionTile(
                      text: answers[i],
                      onTap: () => setState(() => _selected = i),
                      state: _selected == i
                          ? OptionState.selected
                          : OptionState.idle,
                      key: ValueKey(answers[i]),
                    ),
                    AppSpacing.gapV8,
                  ],
              AppSpacing.gapV8,
            ],
          ),
          AppSpacing.gapV8,
          ChunkyButton(
              label: const Text('Lose a heart'),
              color: AppColors.primary,
              shadowColor: AppColors.primaryDark,
              onTap: () =>
              setState(() {
                if (_hearts > 0) {
                  _hearts = _hearts - 1;
                }
              }),
            )],
      ),
    );
  }
}
