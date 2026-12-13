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
  // int? _selected;
  final _hearts = 5;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GameTopBar(hearts: _hearts, streaks: 12, gems: 450),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          Text('Button', style: Theme.of(context).textTheme.titleLarge),
          AppSpacing.gapV8,
          AppSpacing.gapV8,
          Text('Progress Bar', style: Theme.of(context).textTheme.titleLarge),
          AppSpacing.gapV8,
          LessonProgressBar(value: _progress, color: AppColors.success),
          AppSpacing.gapV8,
          Text('Buttons', style: Theme.of(context).textTheme.titleLarge),
          AppSpacing.gapV8,
          Row(
            children: [
              ChunkyButton(
                label: const Text('+'),
                onTap: () => setState(() {
                  _progress += 0.1;
                }),
                color: AppColors.primary,
                shadowColor: AppColors.primaryDark,
              ),
              ChunkyButton(
                label: const Text('-'),
                onTap: () => setState(() {
                  _progress -= 0.1;
                }),
                color: AppColors.primary,
                shadowColor: AppColors.primaryDark,
              ),
            ],
          ),
          AppSpacing.gapV8,
          for(final s in OptionState.values) Column(
            children: [
              OptionTile(text: s.name, state: s),
              AppSpacing.gapV8
            ],),
          AppSpacing.gapV8
        ],
      ),
    );
  }
}
