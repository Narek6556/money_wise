import 'package:easy_localization/easy_localization.dart';
import 'package:money_wise/features/expenses/presentation/widgets/create_label_sheet.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/shared/domain/models/label.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// Rotating palette for inline-created labels — no color picker UI yet.
const _newLabelPalette = [
  '#FF9500',
  '#007AFF',
  '#5856D6',
  '#FF2D55',
  '#34C759',
  '#FF9F0A',
  '#30B0C7',
  '#BF5AF2',
  '#32ADE6',
  '#8E8E93',
];

/// Pick an existing label, or create a new one inline by typing a name that
/// doesn't match any existing label and tapping the "Create" row.
class LabelPickerSheet extends HookWidget {
  const LabelPickerSheet({
    super.key,
    required this.labels,
    required this.onCreate,
  });

  final List<Label> labels;
  final Future<Label> Function(String name, String color) onCreate;

  @override
  Widget build(BuildContext context) {
    final searchController = useTextEditingController();
    final query = useValueListenable(searchController).text.trim();
    final isCreating = useState(false);

    final filtered = query.isEmpty
        ? labels
        : labels
              .where((l) => l.name.toLowerCase().contains(query.toLowerCase()))
              .toList();
    final hasExactMatch = filtered.any(
      (l) => l.name.toLowerCase() == query.toLowerCase(),
    );

    Future<void> create() async {
      if (query.isEmpty || isCreating.value) return;
      isCreating.value = true;
      final color = _newLabelPalette[labels.length % _newLabelPalette.length];
      final label = await onCreate(query, color);
      if (context.mounted) Navigator.of(context).pop(label);
    }

    Future<void> openCreateSheet() async {
      final created = await showModalBottomSheet<Label>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: AppColors.surface,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheetBr),
        builder: (_) =>
            CreateLabelSheet(existingLabels: labels, onCreate: onCreate),
      );
      if (created != null && context.mounted) {
        Navigator.of(context).pop(created);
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
                    LocaleKeys.expenses_choose_label.tr(),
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
              const SizedBox(height: 18),
              AppTextField(
                controller: searchController,
                hintText: LocaleKeys.expenses_search_labels.tr(),
                autofocus: false,
              ),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: openCreateSheet,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.accent,
                            width: 1.5,
                          ),
                        ),
                        child: const Icon(
                          PhosphorIconsBold.plus,
                          size: 13,
                          color: AppColors.accent,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.s9),
                      Text(
                        LocaleKeys.expenses_create_new_label.tr(),
                        style: AppTextStyles.addIncomeLabel.copyWith(
                          color: AppColors.accent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final label in filtered)
                      _LabelRow(
                        label: label,
                        onTap: () => Navigator.of(context).pop(label),
                      ),
                    if (query.isNotEmpty && !hasExactMatch)
                      GestureDetector(
                        onTap: create,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          child: Row(
                            children: [
                              Container(
                                width: 22,
                                height: 22,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(7),
                                  border: Border.all(
                                    color: AppColors.accent,
                                    width: 1.5,
                                  ),
                                ),
                                child: const Icon(
                                  PhosphorIconsBold.plus,
                                  size: 12,
                                  color: AppColors.accent,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.s9),
                              Expanded(
                                child: Text(
                                  LocaleKeys.expenses_create_label.tr(
                                    args: [query],
                                  ),
                                  style: AppTextStyles.addIncomeLabel.copyWith(
                                    color: AppColors.accent,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LabelRow extends StatelessWidget {
  const _LabelRow({required this.label, required this.onTap});

  final Label label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 13),
        child: Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.fromHex(label.color),
              ),
            ),
            const SizedBox(width: AppSpacing.s11),
            Text(
              label.name,
              style: AppTextStyles.fieldValue.copyWith(color: AppColors.fg),
            ),
          ],
        ),
      ),
    );
  }
}
