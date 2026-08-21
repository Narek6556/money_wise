import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/config/di/injection.dart';
import 'package:money_wise/features/expenses/presentation/store/expense_detail_store.dart';
import 'package:money_wise/features/expenses/presentation/widgets/calendar_picker_sheet.dart';
import 'package:money_wise/features/expenses/presentation/widgets/expense_form_fields.dart';
import 'package:money_wise/features/expenses/presentation/widgets/label_picker_sheet.dart';
import 'package:money_wise/shared/domain/models/expense.dart';
import 'package:money_wise/shared/domain/models/label.dart';
import 'package:money_wise/shared/widgets/top_toast.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:provider/provider.dart';

@RoutePage()
class ExpenseDetailPage extends HookWidget {
  const ExpenseDetailPage({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    return Provider<ExpenseDetailStore>(
      create: (_) => getIt<ExpenseDetailStore>(),
      dispose: (_, store) => store.dispose(),
      child: _ExpenseDetailView(id: id),
    );
  }
}

class _ExpenseDetailView extends HookWidget {
  const _ExpenseDetailView({required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    final store = context.read<ExpenseDetailStore>();

    useEffect(() {
      store.load(id);
      return null;
    }, [store, id]);

    useEffect(() {
      final sub = store.errors$.listen((msg) {
        if (context.mounted) showTopToast(context, msg.tr());
      });
      return sub.cancel;
    }, [store]);

    final isEditing = useState(false);
    final amountController = useTextEditingController();
    final descriptionController = useTextEditingController();
    final selectedLabel = useState<Label?>(null);
    final selectedDate = useState<DateTime>(DateTime.now());
    final amountText = useValueListenable(amountController);
    final descriptionText = useValueListenable(descriptionController);

    final parsedAmount = int.tryParse(amountText.text.trim());
    final canSave = parsedAmount != null &&
        parsedAmount > 0 &&
        descriptionText.text.trim().isNotEmpty &&
        selectedLabel.value != null;

    void enterEdit() {
      final expense = store.expense;
      if (expense == null) return;
      amountController.text = expense.amount.toString();
      descriptionController.text = expense.description;
      selectedLabel.value = store.labelFor(expense.labelId);
      selectedDate.value = expense.date;
      isEditing.value = true;
    }

    void cancelEdit() => isEditing.value = false;

    Future<void> pickLabel() async {
      final label = await showModalBottomSheet<Label>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: AppColors.surface,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheetBr),
        builder: (_) => LabelPickerSheet(
          labels: store.labels,
          onCreate: store.createLabel,
        ),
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
      await store.save(
        amount: parsedAmount,
        description: descriptionText.text.trim(),
        labelId: selectedLabel.value!.id,
        date: selectedDate.value,
      );
      isEditing.value = false;
    }

    Future<void> confirmDelete() async {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(LocaleKeys.expenses_delete_confirm_title.tr()),
          content: Text(LocaleKeys.expenses_delete_confirm_message.tr()),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(LocaleKeys.expenses_cancel.tr()),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(
                LocaleKeys.expenses_delete.tr(),
                style: const TextStyle(color: AppColors.error),
              ),
            ),
          ],
        ),
      );
      if (confirmed ?? false) store.delete();
    }

    return Scaffold(
      backgroundColor: AppColors.bg,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: AppColors.bg,
        elevation: 0,
        title: Text(
          LocaleKeys.expenses_detail_title.tr(),
          style: AppTextStyles.sectionTitle,
        ),
        leading: IconButton(
          icon: const Icon(PhosphorIconsRegular.caretLeft),
          onPressed: context.router.maybePop,
        ),
        actions: [
          Observer(
            builder: (context) {
              if (store.isLoading || store.expense == null) {
                return const SizedBox.shrink();
              }
              if (isEditing.value) {
                return Row(
                  children: [
                    IconButton(
                      icon: const Icon(PhosphorIconsRegular.x),
                      onPressed: store.isSaving ? null : cancelEdit,
                    ),
                    IconButton(
                      icon: const Icon(PhosphorIconsRegular.check),
                      color: canSave ? AppColors.accent : AppColors.faint,
                      onPressed: (canSave && !store.isSaving) ? save : null,
                    ),
                  ],
                );
              }
              return Row(
                children: [
                  IconButton(
                    icon: const Icon(PhosphorIconsRegular.pencilSimple),
                    onPressed: enterEdit,
                  ),
                  IconButton(
                    icon: const Icon(PhosphorIconsRegular.trash),
                    onPressed: store.isDeleting ? null : confirmDelete,
                  ),
                ],
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Observer(
          builder: (context) {
            if (store.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            final expense = store.expense;
            if (expense == null) {
              return EmptyState(
                message: LocaleKeys.expenses_not_found.tr(),
                icon: PhosphorIconsRegular.receipt,
              );
            }
            return isEditing.value
                ? _EditForm(
                    amountController: amountController,
                    descriptionController: descriptionController,
                    selectedLabel: selectedLabel.value,
                    selectedDate: selectedDate.value,
                    onPickLabel: pickLabel,
                    onPickDate: pickDate,
                  )
                : _ViewDetails(
                    expense: expense,
                    label: store.labelFor(expense.labelId),
                  );
          },
        ),
      ),
    );
  }
}

class _ViewDetails extends HookWidget {
  const _ViewDetails({required this.expense, required this.label});

  final Expense expense;
  final Label? label;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.s16),
      children: [
        Text.rich(
          TextSpan(
            text: CurrencyFormatter.formatNumber(expense.amount),
            style: AppTextStyles.amountHero.copyWith(color: AppColors.fg),
            children: [
              const WidgetSpan(child: SizedBox(width: 4)),
              TextSpan(
                text: 'AMD',
                style: TextStyle(
                  fontSize: AppTextStyles.amountHero.fontSize! * 0.62,
                  fontWeight: FontWeight.w600,
                  color: AppColors.muted,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s8),
        Text(
          expense.description,
          style: AppTextStyles.fieldValue.copyWith(color: AppColors.fgSoft),
        ),
        const SizedBox(height: AppSpacing.s20),
        FieldLabel(text: LocaleKeys.expenses_label.tr()),
        Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.bg,
            border: Border.all(color: AppColors.border),
            borderRadius: const BorderRadius.all(Radius.circular(AppRadius.md)),
          ),
          child: Row(
            children: [
              if (label != null)
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.fromHex(label!.color),
                  ),
                )
              else
                const Icon(
                  PhosphorIconsRegular.tag,
                  size: 18,
                  color: AppColors.muted,
                ),
              const SizedBox(width: AppSpacing.s9),
              Text(
                label?.name ?? LocaleKeys.expenses_unlabeled.tr(),
                style: AppTextStyles.fieldValue.copyWith(color: AppColors.fg),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s16),
        FieldLabel(text: LocaleKeys.expenses_date.tr()),
        Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.bg,
            border: Border.all(color: AppColors.border),
            borderRadius: const BorderRadius.all(Radius.circular(AppRadius.md)),
          ),
          child: Row(
            children: [
              const Icon(
                PhosphorIconsRegular.calendarBlank,
                size: 18,
                color: AppColors.muted,
              ),
              const SizedBox(width: AppSpacing.s9),
              Text(
                DateFormat.yMMMd(
                  context.locale.languageCode,
                ).format(expense.date),
                style: AppTextStyles.fieldValue.copyWith(color: AppColors.fg),
              ),
            ],
          ),
        ),
        if (expense.note != null && expense.note!.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.s16),
          FieldLabel(text: LocaleKeys.expenses_note.tr()),
          Text(
            expense.note!,
            style: AppTextStyles.fieldValue.copyWith(color: AppColors.fgSoft),
          ),
        ],
      ],
    );
  }
}

class _EditForm extends HookWidget {
  const _EditForm({
    required this.amountController,
    required this.descriptionController,
    required this.selectedLabel,
    required this.selectedDate,
    required this.onPickLabel,
    required this.onPickDate,
  });

  final TextEditingController amountController;
  final TextEditingController descriptionController;
  final Label? selectedLabel;
  final DateTime selectedDate;
  final VoidCallback onPickLabel;
  final VoidCallback onPickDate;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.s16),
      children: [
        AppTextField(
          controller: amountController,
          label: LocaleKeys.expenses_amount_label.tr(),
          hintText: '0',
          suffixText: 'AMD',
          keyboardType: TextInputType.number,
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
          onTap: onPickLabel,
          leading: selectedLabel != null
              ? Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.fromHex(selectedLabel!.color),
                  ),
                )
              : const Icon(
                  PhosphorIconsRegular.tag,
                  size: 18,
                  color: AppColors.muted,
                ),
          text: selectedLabel?.name ?? LocaleKeys.expenses_none_selected.tr(),
          textColor:
              selectedLabel != null ? AppColors.fg : AppColors.faint,
          trailing: PhosphorIconsRegular.caretRight,
        ),
        const SizedBox(height: AppSpacing.s16),
        FieldLabel(text: LocaleKeys.expenses_date.tr()),
        BoxedRow(
          onTap: onPickDate,
          leading: const Icon(
            PhosphorIconsRegular.calendarBlank,
            size: 18,
            color: AppColors.muted,
          ),
          text: DateFormat.yMMMd(
            context.locale.languageCode,
          ).format(selectedDate),
          textColor: AppColors.fg,
        ),
      ],
    );
  }
}
