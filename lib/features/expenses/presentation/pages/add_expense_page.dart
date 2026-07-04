import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/config/di/injection.dart';
import 'package:money_wise/features/expenses/presentation/store/expense_store.dart';
import 'package:money_wise/features/expenses/presentation/widgets/label_picker_sheet.dart';
import 'package:money_wise/shared/domain/models/label.dart';
import 'package:money_wise/shared/domain/models/nav_event.dart';
import 'package:money_wise/shared/widgets/top_toast.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:provider/provider.dart';

@RoutePage()
class AddExpensePage extends HookWidget {
  const AddExpensePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider<ExpenseStore>(
      create: (_) => getIt<ExpenseStore>(),
      dispose: (_, store) => store.dispose(),
      child: const _AddExpenseView(),
    );
  }
}

class _AddExpenseView extends HookWidget {
  const _AddExpenseView();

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
    final descriptionController = useTextEditingController();
    final selectedLabel = useState<Label?>(null);
    final selectedDate = useState<DateTime>(DateTime.now());

    Future<void> pickLabel() async {
      final label = await showModalBottomSheet<Label>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: AppColors.surface,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheetBr),
        builder: (_) => LabelPickerSheet(labels: store.labels),
      );
      if (label != null) selectedLabel.value = label;
    }

    Future<void> save() async {
      final amount = int.tryParse(amountController.text.trim());
      final description = descriptionController.text.trim();
      final label = selectedLabel.value;
      if (amount == null ||
          amount <= 0 ||
          description.isEmpty ||
          label == null) {
        showTopToast(context, LocaleKeys.expenses_validation.tr());
        return;
      }
      await store.addExpense(
        amount: amount,
        description: description,
        labelId: label.id,
        date: selectedDate.value,
      );
    }

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title:
            Text(LocaleKeys.expenses_add_expense.tr(), style: AppTextStyles.sectionTitle),
        leading: IconButton(
          icon: const Icon(PhosphorIconsRegular.x),
          onPressed: context.router.maybePop,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.s16),
        children: [
          TextField(
            controller: amountController,
            autofocus: true,
            keyboardType: TextInputType.number,
            decoration:
                InputDecoration(labelText: LocaleKeys.expenses_amount_label.tr()),
          ),
          const SizedBox(height: AppSpacing.s16),
          TextField(
            controller: descriptionController,
            decoration:
                InputDecoration(labelText: LocaleKeys.expenses_description.tr()),
          ),
          const SizedBox(height: AppSpacing.s8),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(LocaleKeys.expenses_label.tr()),
            subtitle:
                Text(selectedLabel.value?.name ?? LocaleKeys.expenses_none_selected.tr()),
            trailing: const Icon(PhosphorIconsRegular.caretRight),
            onTap: pickLabel,
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(LocaleKeys.expenses_date.tr()),
            subtitle: Text(
              DateFormat.yMMMd(context.locale.languageCode)
                  .format(selectedDate.value),
            ),
            trailing: const Icon(PhosphorIconsRegular.calendarBlank),
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: selectedDate.value,
                firstDate: DateTime(2020),
                lastDate: DateTime(2100),
              );
              if (picked != null) selectedDate.value = picked;
            },
          ),
          const SizedBox(height: AppSpacing.s24),
          Observer(
            builder: (context) => FilledButton(
              onPressed: store.isSaving ? null : save,
              child: Text(LocaleKeys.expenses_save_expense.tr()),
            ),
          ),
        ],
      ),
    );
  }
}
