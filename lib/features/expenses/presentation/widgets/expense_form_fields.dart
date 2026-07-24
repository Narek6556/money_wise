import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise_design_system/design_system.dart';

/// Date picker themed with app colors instead of Material defaults. Shared
/// by the Add and Edit expense forms' date field.
Future<DateTime?> showAppDatePicker({
  required BuildContext context,
  required DateTime initialDate,
  DateTime? firstDate,
  DateTime? lastDate,
}) {
  return showDatePicker(
    context: context,
    initialDate: initialDate,
    firstDate: firstDate ?? DateTime(2020),
    lastDate: lastDate ?? DateTime(2100),
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppColors.accent,
            onPrimary: Colors.white,
            surface: AppColors.surface,
            onSurface: AppColors.fg,
          ),
          dialogTheme: const DialogThemeData(
            shape: RoundedRectangleBorder(borderRadius: AppRadius.card),
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(foregroundColor: AppColors.accent),
          ),
        ),
        child: child!,
      );
    },
  );
}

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
