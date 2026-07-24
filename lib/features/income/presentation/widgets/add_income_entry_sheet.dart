import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class AddIncomeEntrySheet extends HookWidget {
  const AddIncomeEntrySheet({super.key, required this.onSave});

  final void Function(String source, int amount) onSave;

  @override
  Widget build(BuildContext context) {
    final sourceController = useTextEditingController();
    final amountController = useTextEditingController();
    final amountFocusNode = useFocusNode();
    final sourceText = useValueListenable(sourceController);
    final amountText = useValueListenable(amountController);

    final parsedAmount = int.tryParse(amountText.text);
    final canSave = sourceText.text.trim().isNotEmpty &&
        parsedAmount != null &&
        parsedAmount > 0;

    void save() {
      if (!canSave) return;
      onSave(sourceText.text.trim(), parsedAmount);
      Navigator.of(context).pop();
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
                    LocaleKeys.dashboard_add_income_entry.tr(),
                    style: AppTextStyles.sheetTitle.copyWith(color: AppColors.fg),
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
              const SizedBox(height: 24),
              AppTextField(
                controller: sourceController,
                label: LocaleKeys.income_source.tr(),
                hintText: LocaleKeys.income_source_hint.tr(),
                autofocus: true,
              ),
              const SizedBox(height: 24),
              AppTextField(
                controller: amountController,
                focusNode: amountFocusNode,
                label: LocaleKeys.income_amount.tr(),
                hintText: '0',
                suffixText: 'AMD',
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                large: true,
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
                              color: const Color(0xFF3A56D8).withValues(alpha: 0.60),
                              offset: const Offset(0, 10),
                              blurRadius: 24,
                              spreadRadius: -10,
                            ),
                          ]
                        : null,
                  ),
                  child: Text(
                    LocaleKeys.income_save.tr(),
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
