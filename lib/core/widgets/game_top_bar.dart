import 'package:funedu/core/theme/game_colors.dart';
import 'package:funedu/core/theme/styles/app_spacing.dart';
import 'package:funedu/core/widgets/stat_badge.dart';
import 'package:material_ui/material_ui.dart';

class GameTopBar extends StatelessWidget implements PreferredSizeWidget {
  const new({
    required this.hearts,
    required this.streaks,
    required this.gems,
    super.key,
  });

  final int hearts;
  final int streaks;
  final int gems;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsGeometry.all(AppSpacing.lg),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          StatBadge(
              icon: Icons.local_fire_department,
              value: streaks,
              color: colors.streak
          ),
          StatBadge(
              icon: Icons.diamond,
              value: gems,
              color: colors.gem
          ),
          StatBadge(
              icon: Icons.favorite,
              value: hearts,
              color: colors.heart
          )
        ],),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}
