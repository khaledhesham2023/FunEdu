import 'package:funedu/core/theme/app_colors.dart';
import 'package:funedu/core/theme/styles/app_durations.dart';
import 'package:funedu/core/theme/styles/app_radius.dart';
import 'package:funedu/core/theme/styles/app_shadows.dart';
import 'package:funedu/core/theme/styles/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class ChunkyButton extends StatefulWidget {
  const new({
    required this.label,
    required this.color,
    required this.shadowColor,
    this.width,
    this.depth = 4,
    this.onTap,
    super.key,
  });

  final Widget label;
  final VoidCallback? onTap;
  final Color color;
  final Color shadowColor;
  final double? width;
  final double depth;

  @override
  State<ChunkyButton> createState() => _ChunkyButtonState();
}

class _ChunkyButtonState extends State<ChunkyButton> {
  bool _pressed = false;
  void _onDown(TapDownDetails _) {
    setState(() {
      _pressed = true;
    });
  }

  void _onUp(TapUpDetails _) {
    setState(() {
      _pressed = false;
    });
    widget.onTap?.call();
  }

  void _onCancel() {
    setState(() {
      _pressed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;

    return GestureDetector(
      onTapDown: enabled ? _onDown : null,
      onTapUp: enabled ? _onUp : null,
      onTapCancel: enabled ? _onCancel : null,
      child: AnimatedContainer(
        width: widget.width,
        duration: AppDurations.fast,
        margin: EdgeInsets.only(
          top: _pressed ? widget.depth : 0,
          bottom: _pressed ? 0 : widget.depth,
        ),
        decoration: BoxDecoration(
          color: enabled ? widget.color : AppColors.grey300,
          borderRadius: AppRadius.lgAll,
          boxShadow: AppShadows.chunky(
            enabled ? widget.shadowColor : AppColors.grey500,
            depth: _pressed ? 0 : widget.depth,
          ),
        ),
        child: Padding(
          padding: const EdgeInsetsGeometry.all(AppSpacing.lg),
          child: Center(child: widget.label),
        ),
      ),
    );
  }
}
