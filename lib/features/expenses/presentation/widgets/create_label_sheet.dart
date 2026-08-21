import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise/shared/domain/models/label.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// Full color palette offered when creating a label. Filtered against colors
/// already used by existing labels so a new label never visually collides
/// with one that's already in the list.
const _labelColorSwatches = [
  '#4E6CF0',
  '#3AACBC',
  '#2EA65C',
  '#D09838',
  '#E5484D',
  '#B06CC9',
  '#4D78C4',
  '#E0637B',
  '#8A8A9A',
  '#1C1C26',
  '#5FBF7A',
  '#F2A65A',
];

/// "New label" bottom sheet opened from [LabelPickerSheet]'s
/// "Create new label" row. Pops with the created [Label] on success.
class CreateLabelSheet extends HookWidget {
  const CreateLabelSheet({
    super.key,
    required this.existingLabels,
    required this.onCreate,
  });

  final List<Label> existingLabels;
  final Future<Label> Function(String name, String color) onCreate;

  @override
  Widget build(BuildContext context) {
    final usedColors = existingLabels
        .map((l) => l.color.toUpperCase())
        .toSet();
    final availableColors = _labelColorSwatches
        .where((hex) => !usedColors.contains(hex.toUpperCase()))
        .toList();
    final swatches = availableColors.isEmpty
        ? _labelColorSwatches
        : availableColors;

    final titleController = useTextEditingController();
    final title = useValueListenable(titleController).text.trim();
    final selectedColor = useState(swatches.first);
    final isSaving = useState(false);

    final canSave = title.isNotEmpty && !isSaving.value;

    Future<void> save() async {
      if (!canSave) return;
      isSaving.value = true;
      try {
        final label = await onCreate(title, selectedColor.value);
        if (context.mounted) Navigator.of(context).pop(label);
      } catch (_) {
        // Hand the button back rather than leaving it latched off — a failed
        // write used to disable "Create label" for good, with nothing on
        // screen to say why.
        isSaving.value = false;
      }
    }

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 5,
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: const BoxDecoration(
                    color: AppColors.border2,
                    borderRadius: BorderRadius.all(Radius.circular(2.5)),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.expenses_new_label_title.tr(),
                    style: AppTextStyles.sheetTitle.copyWith(
                      color: AppColors.fg,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: const BoxDecoration(
                        color: AppColors.bg,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        PhosphorIconsRegular.x,
                        size: 14,
                        color: AppColors.muted,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.fromHex(selectedColor.value),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.fromHex(
                            selectedColor.value,
                          ).withValues(alpha: 0.4),
                          offset: const Offset(0, 4),
                          blurRadius: 10,
                          spreadRadius: -3,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s11),
                  Expanded(
                    child: AppTextField(
                      controller: titleController,
                      hintText: LocaleKeys.expenses_label_title_hint.tr(),
                      autofocus: true,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                LocaleKeys.expenses_color.tr().toUpperCase(),
                style: AppTextStyles.fieldLabel.copyWith(
                  color: AppColors.faint,
                ),
              ),
              const SizedBox(height: 11),
              GridView.count(
                crossAxisCount: 6,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                children: [
                  for (final hex in swatches)
                    _ColorSwatch(
                      color: hex,
                      selected: selectedColor.value == hex,
                      onTap: () => selectedColor.value = hex,
                    ),
                ],
              ),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: canSave ? save : null,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  curve: AppAnim.ease,
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: canSave
                        ? const LinearGradient(
                            begin: Alignment(-0.94, -0.34),
                            end: Alignment(0.94, 0.34),
                            colors: [AppColors.accent, AppColors.accent2],
                          )
                        : null,
                    color: canSave ? null : AppColors.border,
                    borderRadius: const BorderRadius.all(Radius.circular(14)),
                    boxShadow: canSave
                        ? [
                            BoxShadow(
                              color: const Color(
                                0xFF3A56D8,
                              ).withValues(alpha: 0.60),
                              offset: const Offset(0, 10),
                              blurRadius: 24,
                              spreadRadius: -10,
                            ),
                          ]
                        : null,
                  ),
                  child: Text(
                    LocaleKeys.expenses_create_label_action.tr(),
                    style: AppTextStyles.buttonLabel.copyWith(
                      color: canSave ? Colors.white : AppColors.muted,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  const _ColorSwatch({
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final String color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final swatchColor = AppColors.fromHex(color);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: swatchColor,
          boxShadow: selected
              ? [
                  BoxShadow(color: swatchColor, spreadRadius: 4),
                  const BoxShadow(color: Colors.white, spreadRadius: 2),
                ]
              : null,
        ),
        child: selected
            ? const Icon(PhosphorIconsBold.check, size: 16, color: Colors.white)
            : null,
      ),
    );
  }
}
