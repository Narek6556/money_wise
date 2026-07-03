import 'package:flutter/material.dart';
import 'package:money_wise_design_system/design_system.dart';

/// Shows a temporary, calm (non-red) banner at the top of the screen.
/// Used by pages to surface store `errors$` messages.
void showTopToast(BuildContext context, String message) {
  final overlay = Overlay.of(context);
  late OverlayEntry entry;
  entry = OverlayEntry(
    builder: (context) => Positioned(
      top: MediaQuery.of(context).padding.top + AppSpacing.s8,
      left: AppSpacing.s16,
      right: AppSpacing.s16,
      child: Material(
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
            vertical: AppSpacing.s13,
          ),
          decoration: const BoxDecoration(
            color: AppColors.fg,
            borderRadius: AppRadius.card,
          ),
          child: Text(
            message,
            style: AppTextStyles.expenseDesc.copyWith(color: AppColors.surface),
          ),
        ),
      ),
    ),
  );
  overlay.insert(entry);
  Future.delayed(const Duration(seconds: 3), entry.remove);
}
