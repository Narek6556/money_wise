import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// Month navigation header ("‹ June 2026 ›"). Dumb widget — no store access.
class MonthSelector extends HookWidget {
  const MonthSelector({
    super.key,
    required this.label,
    required this.onPrevious,
    required this.onNext,
    this.canGoNext = true,
  });

  final String label;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final bool canGoNext;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _ChevronButton(icon: PhosphorIconsRegular.caretLeft, onTap: onPrevious),
        const SizedBox(width: AppSpacing.s4),
        Text(label, style: AppTextStyles.monthLabel.copyWith(color: AppColors.fg)),
        const SizedBox(width: AppSpacing.s4),
        _ChevronButton(
          icon: PhosphorIconsRegular.caretRight,
          onTap: canGoNext ? onNext : null,
        ),
      ],
    );
  }
}

class _ChevronButton extends HookWidget {
  const _ChevronButton({required this.icon, required this.onTap});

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
