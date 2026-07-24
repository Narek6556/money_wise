import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ExpectedIncomeSheet extends HookWidget {
  const ExpectedIncomeSheet({
    super.key,
    required this.initialMonth,
    required this.initialAmount,
    required this.onSave,
  });

  final DateTime initialMonth;
  final int initialAmount;
  final Future<void> Function(DateTime month, int amount) onSave;

  @override
  Widget build(BuildContext context) {
    final appliesTo = useState(initialMonth);
    final amountController = useTextEditingController(
      text: initialAmount == 0 ? '' : initialAmount.toString(),
    );
    final focusNode = useFocusNode();
    final amountText = useValueListenable(amountController);

    final parsedAmount = int.tryParse(amountText.text);
    final canSave = parsedAmount != null && parsedAmount > 0;

    Future<void> save() async {
      if (!canSave) return;
      await onSave(appliesTo.value, parsedAmount);
      if (context.mounted) Navigator.of(context).pop();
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
                    LocaleKeys.dashboard_expected_income.tr(),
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
              Text(
                LocaleKeys.income_applies_to.tr().toUpperCase(),
                style: AppTextStyles.fieldLabel.copyWith(color: AppColors.faint),
              ),
              const SizedBox(height: 9),
              Container(
                height: 56,
                padding: const EdgeInsets.only(left: 16, right: 12),
                decoration: BoxDecoration(
                  color: AppColors.bg,
                  border: Border.all(color: AppColors.border),
                  borderRadius: const BorderRadius.all(Radius.circular(AppRadius.md)),
                ),
                child: Row(
                  children: [
                    const Icon(
                      PhosphorIconsRegular.calendarBlank,
                      size: 19,
                      color: AppColors.muted,
                    ),
                    const SizedBox(width: AppSpacing.s9),
                    Expanded(
                      child: Text(
                        DateFormat.yMMMM(context.locale.languageCode)
                            .format(appliesTo.value),
                        style: AppTextStyles.fieldValue.copyWith(color: AppColors.fg),
                      ),
                    ),
                    _StepperButton(
                      icon: PhosphorIconsRegular.caretLeft,
                      onTap: () => appliesTo.value = DateTime(
                        appliesTo.value.year,
                        appliesTo.value.month - 1,
                      ),
                    ),
                    const SizedBox(width: 4),
                    _StepperButton(
                      icon: PhosphorIconsRegular.caretRight,
                      onTap: () => appliesTo.value = DateTime(
                        appliesTo.value.year,
                        appliesTo.value.month + 1,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              AppTextField(
                controller: amountController,
                focusNode: focusNode,
                label: LocaleKeys.dashboard_expected_income.tr(),
                hintText: '0',
                suffixText: 'AMD',
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                autofocus: true,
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

class _StepperButton extends StatelessWidget {
  const _StepperButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.all(Radius.circular(9)),
          boxShadow: [
            BoxShadow(
              color: Color(0x0F0E1218),
              offset: Offset(0, 1),
              blurRadius: 2,
            ),
          ],
        ),
        child: Icon(icon, size: 14, color: AppColors.muted),
      ),
    );
  }
}
