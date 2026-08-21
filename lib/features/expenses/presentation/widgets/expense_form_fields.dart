import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise_design_system/design_system.dart';

/// Uppercase label above a form field. Shared by the Add and Edit expense
/// forms.
class FieldLabel extends HookWidget {
  const FieldLabel({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s9),
      child: Text(
        text.toUpperCase(),
        style: AppTextStyles.fieldLabel.copyWith(color: AppColors.faint),
      ),
    );
  }
}

/// Tappable bordered row used for the label/date pickers on the Add and Edit
/// expense forms.
class BoxedRow extends HookWidget {
  const BoxedRow({
    super.key,
    required this.onTap,
    required this.leading,
    required this.text,
    required this.textColor,
    this.trailing,
  });

  final VoidCallback onTap;
  final Widget leading;
  final String text;
  final Color textColor;
  final IconData? trailing;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.bg,
          border: Border.all(color: AppColors.border),
          borderRadius: const BorderRadius.all(Radius.circular(AppRadius.md)),
        ),
        child: Row(
          children: [
            leading,
            const SizedBox(width: AppSpacing.s9),
            Expanded(
              child: Text(
                text,
                style: AppTextStyles.fieldValue.copyWith(color: textColor),
              ),
            ),
            if (trailing != null)
              Icon(trailing, size: 16, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}
