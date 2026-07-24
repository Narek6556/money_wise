import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise_design_system/design_system.dart';

/// Small boxed chevron button used for prev/next navigation (month, day,
/// week). Disabled (dim, no press animation) when [onTap] is null.
class ChevronButton extends HookWidget {
  const ChevronButton({super.key, required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final pressed = useState(false);
    final enabled = onTap != null;
    return GestureDetector(
      onTapDown: enabled ? (_) => pressed.value = true : null,
      onTapUp: enabled ? (_) => pressed.value = false : null,
      onTapCancel: enabled ? () => pressed.value = false : null,
      onTap: onTap,
      child: AnimatedScale(
        scale: pressed.value ? 0.9 : 1.0,
        duration: AppAnim.buttonPress,
        curve: AppAnim.ease,
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.sm),
            border: Border.all(color: AppColors.border2),
          ),
          child: Icon(
            icon,
            size: 20,
            color: enabled ? AppColors.muted : AppColors.faint,
          ),
        ),
      ),
    );
  }
}
