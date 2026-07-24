import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/shared/widgets/chevron_button.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// Month navigation header ("‹ June 2026 ›"). Dumb widget — no store access.
class MonthSelector extends HookWidget {
  const MonthSelector({
    super.key,
    required this.label,
    required this.onPrevious,
    required this.onNext,
    this.onLabelTap,
    this.canGoNext = true,
  });

  final String label;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback? onLabelTap;
  final bool canGoNext;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ChevronButton(icon: PhosphorIconsRegular.caretLeft, onTap: onPrevious),
        const SizedBox(width: AppSpacing.s4),
        GestureDetector(
          onTap: onLabelTap,
          child: Text(
            label,
            style: AppTextStyles.monthLabel.copyWith(color: AppColors.fg),
          ),
        ),
        const SizedBox(width: AppSpacing.s4),
        ChevronButton(
          icon: PhosphorIconsRegular.caretRight,
          onTap: canGoNext ? onNext : null,
        ),
      ],
    );
  }
}
