import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// Gradient floating action button. Circular (icon only) by default; pass a
/// [label] for the extended variant. Press-scales on tap.
class AppFab extends HookWidget {
  const AppFab({
    super.key,
    required this.onTap,
    this.icon,
    this.label,
  });

  final VoidCallback onTap;
  final IconData? icon;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final pressed = useState(false);
    final isExtended = label != null;
    return GestureDetector(
      onTapDown: (_) => pressed.value = true,
      onTapUp: (_) => pressed.value = false,
      onTapCancel: () => pressed.value = false,
      onTap: onTap,
      child: AnimatedScale(
        scale: pressed.value ? 0.95 : 1.0,
        duration: AppAnim.buttonPress,
        curve: AppAnim.ease,
        child: Container(
          height: 54,
          width: isExtended ? null : 54,
          padding: isExtended
              ? const EdgeInsets.symmetric(horizontal: AppSpacing.s20)
              : EdgeInsets.zero,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.accent, AppColors.accent2],
            ),
            borderRadius: BorderRadius.circular(AppRadius.fab),
            boxShadow: AppShadows.fab,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon ?? PhosphorIconsBold.plus, size: 22, color: Colors.white),
              if (isExtended) ...[
                const SizedBox(width: AppSpacing.s8),
                Text(
                  label!,
                  style: AppTextStyles.addIncomeLabel.copyWith(color: Colors.white),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
