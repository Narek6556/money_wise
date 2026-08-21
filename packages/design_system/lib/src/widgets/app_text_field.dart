import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../tokens/app_anim.dart';
import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_spacing.dart';
import '../tokens/app_text_styles.dart';

/// Single boxed text-input control used across the app — bottom sheets and
/// forms alike. Renders an optional uppercase field label above a bordered
/// box that highlights (border + focus ring) while focused; the label above
/// also picks up the focus color while the field is focused.
///
/// This is the only text-input widget the app should use; do not reach for
/// a bare [TextField] outside this file.
///
/// A [focusNode] is optional — when omitted, the field manages its own
/// internally so focus styling always works without the caller having to
/// wire one up.
class AppTextField extends StatefulWidget {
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
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  FocusNode? _ownedFocusNode;

  FocusNode get _focusNode => widget.focusNode ?? _ownedFocusNode!;

  @override
  void initState() {
    super.initState();
    if (widget.focusNode == null) _ownedFocusNode = FocusNode();
  }

  @override
  void didUpdateWidget(covariant AppTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode == null && widget.focusNode != null) {
      _ownedFocusNode?.dispose();
      _ownedFocusNode = null;
    } else if (oldWidget.focusNode != null && widget.focusNode == null) {
      _ownedFocusNode = FocusNode();
    }
  }

  @override
  void dispose() {
    _ownedFocusNode?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final field = ListenableBuilder(
      listenable: _focusNode,
      builder: (context, _) {
        final isFocused = _focusNode.hasFocus;
        final textStyle =
            (widget.large ? AppTextStyles.amountMini : AppTextStyles.fieldValue)
                .copyWith(color: AppColors.fg);
        return AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: AppAnim.ease,
          height: widget.large ? 64 : 52,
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
                  controller: widget.controller,
                  focusNode: _focusNode,
                  autofocus: widget.autofocus,
                  keyboardType: widget.keyboardType,
                  inputFormatters: widget.inputFormatters,
                  onChanged: widget.onChanged,
                  style: textStyle,
                  textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(
                    filled: false,
                    border: InputBorder.none,
                    isCollapsed: true,
                    hintText: widget.hintText,
                    hintStyle: textStyle.copyWith(color: AppColors.faint),
                  ),
                ),
              ),
              if (widget.suffixText != null) ...[
                const SizedBox(width: 10),
                Text(
                  widget.suffixText!,
                  style: AppTextStyles.fieldLabel.copyWith(color: AppColors.muted),
                ),
              ],
            ],
          ),
        );
      },
    );

    if (widget.label == null) return field;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ListenableBuilder(
          listenable: _focusNode,
          builder: (context, _) => Text(
            widget.label!.toUpperCase(),
            style: AppTextStyles.fieldLabel.copyWith(
              color: _focusNode.hasFocus ? AppColors.accent : AppColors.faint,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.s9),
        field,
      ],
    );
  }
}
