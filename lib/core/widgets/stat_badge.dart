import 'package:funedu/core/theme/styles/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class StatBadge extends StatelessWidget {
  const new(
      {
        required this.icon,
        required this.value,
        required this.color,
        super.key}
      );

  final IconData icon;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color,),
        AppSpacing.gapH8,
        Text(
          '$value',
          style: Theme.of(context)
        .textTheme.titleMedium?.copyWith(color: color))
      ],
    );
  }
}
