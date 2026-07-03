import 'package:auto_route/auto_route.dart';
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
import 'package:provider/provider.dart';

const List<String> _monthAbbr = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

String _formatDate(DateTime d) => '${_monthAbbr[d.month - 1]} ${d.day}, ${d.year}';

@RoutePage()
class AddExpensePage extends HookWidget {
  const AddExpensePage({super.key});

  @override
  Widget build(BuildContext context) {
    final store = useMemoized(() => getIt<ExpenseStore>());
    useEffect(() => store.dispose, []);

    useEffect(() {
      final router = context.router;
      final sub = store.navigation$.listen((event) {
        if (event is NavPop) router.maybePop();
      });
      return sub.cancel;
    }, [store]);

    useEffect(() {
      final sub = store.errors$.listen((msg) {
        if (context.mounted) showTopToast(context, msg);
      });
      return sub.cancel;
    }, [store]);

    return Provider<ExpenseStore>.value(
      value: store,
      child: const _AddExpenseView(),
    );
  }
}

class _AddExpenseView extends HookWidget {
  const _AddExpenseView();

  @override
  Widget build(BuildContext context) {
    final store = context.read<ExpenseStore>();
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
        showTopToast(context, 'Enter an amount, description, and label.');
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
        title: const Text('Add Expense'),
        leading: IconButton(
          icon: const Icon(Icons.close),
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
            decoration: const InputDecoration(labelText: 'Amount (AMD)'),
          ),
          const SizedBox(height: AppSpacing.s16),
          TextField(
            controller: descriptionController,
            decoration: const InputDecoration(labelText: 'Description'),
          ),
          const SizedBox(height: AppSpacing.s8),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Label'),
            subtitle: Text(selectedLabel.value?.name ?? 'None selected'),
            trailing: const Icon(Icons.chevron_right),
            onTap: pickLabel,
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Date'),
            subtitle: Text(_formatDate(selectedDate.value)),
            trailing: const Icon(Icons.calendar_today_outlined),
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
              child: const Text('Save Expense'),
            ),
          ),
        ],
      ),
    );
  }
}
