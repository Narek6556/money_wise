import 'package:easy_localization/easy_localization.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/shared/domain/models/label.dart';
import 'package:money_wise_design_system/design_system.dart';

/// Minimal label picker: choose from existing labels. Inline creation is a TODO
/// for the Labels feature.
class LabelPickerSheet extends HookWidget {
  const LabelPickerSheet({super.key, required this.labels});

  final List<Label> labels;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: const BoxDecoration(
                  color: AppColors.surface2,
                  borderRadius: AppRadius.chipBr,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.s16),
            Text(LocaleKeys.expenses_choose_label.tr(), style: AppTextStyles.sectionTitle),
            const SizedBox(height: AppSpacing.s8),
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: labels.length,
                itemBuilder: (context, index) {
                  final label = labels[index];
                  return ListTile(
                    leading: CircleAvatar(
                      radius: 8,
                      backgroundColor: AppColors.fromHex(label.color),
                    ),
                    title: Text(label.name),
                    onTap: () => Navigator.of(context).pop(label),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
