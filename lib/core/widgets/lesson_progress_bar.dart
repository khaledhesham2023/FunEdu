import 'package:funedu/core/theme/app_colors.dart';
import 'package:funedu/core/theme/styles/app_durations.dart';
import 'package:funedu/core/theme/styles/app_radius.dart';
import 'package:material_ui/material_ui.dart';

class LessonProgressBar extends StatelessWidget {
  const new({
    required this.value,
    required this.color,
    this.height = 16,
    super.key,
  });

  final double value;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    final safeValue = value.clamp(0.0, 1.0);
    return Container(
      height: height,
      decoration: const BoxDecoration(
        color: AppColors.grey300,
        borderRadius: AppRadius.pillAll,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedFractionallySizedBox(
            duration: AppDurations.slow,
            curve: Curves.easeInOut,
            widthFactor: safeValue,
            alignment: Alignment.centerLeft,
            child: Container(
              decoration: BoxDecoration(
                color: color,
                borderRadius: AppRadius.pillAll,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
