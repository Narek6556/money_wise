import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// Top banner confirming a destructive action, with explicit
/// approve/decline icon buttons and a 3-second auto-approve timer.
/// Resolves `true` if approved (tapped or timed out), `false` if declined.
///
/// Takes an already-resolved [overlay] rather than a [BuildContext]: the only
/// caller is `AppNavigator`, which holds a [NavigatorState] whose Overlay is a
/// descendant — so `Overlay.of` on its context would find nothing.
Future<bool> showUndoActionToast(OverlayState overlay, String message) {
  final completer = Completer<bool>();
  late OverlayEntry entry;
  Timer? timer;

  void resolve(bool approved) {
    if (completer.isCompleted) return;
    timer?.cancel();
    completer.complete(approved);
    if (entry.mounted) entry.remove();
  }

  entry = OverlayEntry(
    builder: (context) => Positioned(
      top: MediaQuery.of(context).padding.top + AppSpacing.s8,
      left: AppSpacing.s16,
      right: AppSpacing.s16,
      child: Material(
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.s16,
            AppSpacing.s13,
            AppSpacing.s9,
            AppSpacing.s13,
          ),
          decoration: const BoxDecoration(
            color: AppColors.fg,
            borderRadius: AppRadius.card,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  message,
                  style: AppTextStyles.expenseDesc.copyWith(
                    color: AppColors.surface,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.s9),
              _ToastIconButton(
                icon: PhosphorIconsBold.x,
                onTap: () => resolve(false),
              ),
              const SizedBox(width: AppSpacing.s8),
              _ToastIconButton(
                icon: PhosphorIconsBold.check,
                onTap: () => resolve(true),
              ),
            ],
          ),
        ),
      ),
    ),
  );
  overlay.insert(entry);
  timer = Timer(const Duration(seconds: 3), () => resolve(true));
  return completer.future;
}

class _ToastIconButton extends HookWidget {
  const _ToastIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.14),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 14, color: AppColors.surface),
      ),
    );
  }
}
