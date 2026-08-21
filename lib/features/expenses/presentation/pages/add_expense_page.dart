import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/config/di/injection.dart';
import 'package:money_wise/features/expenses/presentation/store/expense_store.dart';
import 'package:money_wise/features/expenses/presentation/widgets/calendar_picker_sheet.dart';
import 'package:money_wise/features/expenses/presentation/widgets/expense_form_fields.dart';
import 'package:money_wise/features/expenses/presentation/widgets/label_picker_sheet.dart';
import 'package:money_wise/shared/domain/models/label.dart';
import 'package:money_wise/shared/domain/models/nav_event.dart';
import 'package:money_wise/shared/widgets/top_toast.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:provider/provider.dart';

@RoutePage()
class AddExpensePage extends HookWidget {
  const AddExpensePage({super.key, this.initialDate});

  /// Day the form opens on. Callers that were looking at a particular date
  /// pass it through so the expense lands where the user was looking;
  /// omitting it falls back to today.
  final DateTime? initialDate;

  @override
  Widget build(BuildContext context) {
    return Provider<ExpenseStore>(
      create: (_) => getIt<ExpenseStore>(),
      dispose: (_, store) => store.dispose(),
      child: _AddExpenseView(initialDate: initialDate),
    );
  }
}

class _AddExpenseView extends HookWidget {
  const _AddExpenseView({this.initialDate});

  final DateTime? initialDate;

  @override
  Widget build(BuildContext context) {
    final store = context.read<ExpenseStore>();

    useEffect(() {
      final router = context.router;
      final sub = store.navigation$.listen((event) {
        if (event is NavPop) router.maybePop();
      });
      return sub.cancel;
    }, [store]);

    useEffect(() {
      final sub = store.errors$.listen((msg) {
        if (context.mounted) showTopToast(context, msg.tr());
      });
      return sub.cancel;
    }, [store]);

    final amountController = useTextEditingController();
    final amountFocusNode = useFocusNode();
    final descriptionController = useTextEditingController();
    final amountText = useValueListenable(amountController);
    final descriptionText = useValueListenable(descriptionController);
    final selectedLabel = useState<Label?>(null);
    final selectedDate = useState<DateTime>(initialDate ?? DateTime.now());

    final parsedAmount = int.tryParse(amountText.text.trim());
    final canSave =
        parsedAmount != null &&
        parsedAmount > 0 &&
        descriptionText.text.trim().isNotEmpty &&
        selectedLabel.value != null;

    Future<void> pickLabel() async {
      final label = await showModalBottomSheet<Label>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: AppColors.surface,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheetBr),
        builder: (_) =>
            LabelPickerSheet(labels: store.labels, onCreate: store.createLabel),
      );
      if (label != null) selectedLabel.value = label;
    }

    Future<void> pickDate() async {
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: AppColors.surface,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheetBr),
        builder: (_) => CalendarPickerSheet(
          initialYear: selectedDate.value.year,
          initialMonthIndex: selectedDate.value.month - 1,
          isHighlighted: (day) =>
              day.year == selectedDate.value.year &&
              day.month == selectedDate.value.month &&
              day.day == selectedDate.value.day,
          onSelectDay: (day) => selectedDate.value = day,
        ),
      );
    }

    Future<void> save() async {
      if (!canSave) {
        showTopToast(context, LocaleKeys.expenses_validation.tr());
        return;
      }
      await store.addExpense(
        amount: parsedAmount,
        description: descriptionText.text.trim(),
        labelId: selectedLabel.value!.id,
        date: selectedDate.value,
      );
    }

    return Scaffold(
      backgroundColor: AppColors.bg,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: AppColors.bg,
        elevation: 0,
        title: Text(
          LocaleKeys.expenses_add_expense.tr(),
          style: AppTextStyles.sectionTitle,
        ),
        leading: IconButton(
          icon: const Icon(PhosphorIconsRegular.caretLeft),
          onPressed: context.router.maybePop,
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.s16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppTextField(
                      controller: amountController,
                      focusNode: amountFocusNode,
                      label: LocaleKeys.expenses_amount_label.tr(),
                      hintText: '0',
                      suffixText: 'AMD',
                      keyboardType: TextInputType.number,
                      autofocus: true,
                      large: true,
                    ),
                    const SizedBox(height: AppSpacing.s16),
                    AppTextField(
                      controller: descriptionController,
                      label: LocaleKeys.expenses_description.tr(),
                    ),
                    const SizedBox(height: AppSpacing.s16),
                    FieldLabel(text: LocaleKeys.expenses_label.tr()),
                    BoxedRow(
                      onTap: pickLabel,
                      leading: selectedLabel.value != null
                          ? Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.fromHex(
                                  selectedLabel.value!.color,
                                ),
                              ),
                            )
                          : const Icon(
                              PhosphorIconsRegular.tag,
                              size: 18,
                              color: AppColors.muted,
                            ),
                      text:
                          selectedLabel.value?.name ??
                          LocaleKeys.expenses_none_selected.tr(),
                      textColor: selectedLabel.value != null
                          ? AppColors.fg
                          : AppColors.faint,
                      trailing: PhosphorIconsRegular.caretRight,
                    ),
                    const SizedBox(height: AppSpacing.s16),
                    FieldLabel(text: LocaleKeys.expenses_date.tr()),
                    BoxedRow(
                      onTap: pickDate,
                      leading: const Icon(
                        PhosphorIconsRegular.calendarBlank,
                        size: 18,
                        color: AppColors.muted,
                      ),
                      text: DateFormat.yMMMd(
                        context.locale.languageCode,
                      ).format(selectedDate.value),
                      textColor: AppColors.fg,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.s16,
                AppSpacing.s8,
                AppSpacing.s16,
                AppSpacing.s16,
              ),
              child: Observer(
                builder: (context) => GestureDetector(
                  onTap: store.isSaving ? null : save,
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
                      LocaleKeys.expenses_save_expense.tr(),
                      style: AppTextStyles.buttonLabel.copyWith(
                        color: canSave ? Colors.white : AppColors.muted,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
