import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../tokens/app_anim.dart';
import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_spacing.dart';
import '../tokens/app_text_styles.dart';

/// Single boxed text-input control used across the app — bottom sheets and
/// forms alike. Renders an optional uppercase field label above a bordered
/// box that highlights (border + focus ring) while focused.
///
/// This is the only text-input widget the app should use; do not reach for
/// a bare [TextField] outside this file.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    this.focusNode,
    this.label,
    this.hintText,
    this.suffixText,
    this.keyboardType,
    this.inputFormatters,
    this.autofocus = false,
    this.large = false,
    this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final String? label;
  final String? hintText;
  final String? suffixText;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final bool autofocus;

  /// Taller variant (64px) with the larger `amountMini` text style, used for
  /// prominent numeric-amount fields. Regular fields are 52px / `fieldValue`.
  final bool large;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final field = ListenableBuilder(
      listenable: focusNode ?? const _NeverNotify(),
      builder: (context, _) {
        final isFocused = focusNode?.hasFocus ?? false;
        final textStyle =
            (large ? AppTextStyles.amountMini : AppTextStyles.fieldValue)
                .copyWith(color: AppColors.fg);
        return AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: AppAnim.ease,
          height: large ? 64 : 52,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.bg,
            border: Border.all(
              color: isFocused ? AppColors.accent : AppColors.border,
              width: isFocused ? 1.5 : 1,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(AppRadius.md)),
            boxShadow: isFocused
                ? [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: 0.10),
                      blurRadius: 0,
                      spreadRadius: 4,
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  autofocus: autofocus,
                  keyboardType: keyboardType,
                  inputFormatters: inputFormatters,
                  onChanged: onChanged,
                  style: textStyle,
                  textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(
                    filled: false,
                    border: InputBorder.none,
                    isCollapsed: true,
                    hintText: hintText,
                    hintStyle: textStyle.copyWith(color: AppColors.faint),
                  ),
                ),
              ),
              if (suffixText != null) ...[
                const SizedBox(width: 10),
                Text(
                  suffixText!,
                  style: AppTextStyles.fieldLabel.copyWith(color: AppColors.muted),
                ),
              ],
            ],
          ),
        );
      },
    );

    if (label == null) return field;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label!.toUpperCase(),
          style: AppTextStyles.fieldLabel.copyWith(color: AppColors.faint),
        ),
        const SizedBox(height: AppSpacing.s9),
        field,
      ],
    );
  }
}

/// No-op [Listenable] used when [AppTextField.focusNode] is omitted, so the
/// field can still render (unfocused, static) without a null check.
class _NeverNotify extends Listenable {
  const _NeverNotify();

  @override
  void addListener(VoidCallback listener) {}

  @override
  void removeListener(VoidCallback listener) {}
}
