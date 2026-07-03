import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/config/di/injection.dart';
import 'package:money_wise/config/router/app_router.gr.dart';
import 'package:money_wise/features/expenses/presentation/store/expense_store.dart';
import 'package:money_wise/shared/domain/models/nav_event.dart';
import 'package:money_wise/shared/widgets/expense_card.dart';
import 'package:money_wise/shared/widgets/top_toast.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:provider/provider.dart';

@RoutePage()
class ExpenseListPage extends HookWidget {
  const ExpenseListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final store = useMemoized(() => getIt<ExpenseStore>());
    useEffect(() => store.dispose, []);

    useEffect(() {
      final router = context.router;
      final sub = store.navigation$.listen((event) {
        switch (event) {
          case NavPop():
            router.maybePop();
          case NavOpenAddExpense():
            router.push(const AddExpenseRoute());
          case NavOpenExpenseDetail(:final id):
            router.push(ExpenseDetailRoute(id: id));
          case NavOpenMonthlyIncome():
            break;
        }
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
      child: const _ExpenseListView(),
    );
  }
}

class _ExpenseListView extends HookWidget {
  const _ExpenseListView();

  @override
  Widget build(BuildContext context) {
    final store = context.read<ExpenseStore>();
    return Scaffold(
      appBar: AppBar(title: const Text('Expenses')),
      floatingActionButton: FloatingActionButton(
        onPressed: store.openAddExpense,
        child: const Icon(Icons.add),
      ),
      body: Observer(
        builder: (context) {
          final expenses = store.sortedExpenses;
          if (expenses.isEmpty) {
            return EmptyState(
              message:
                  'No expenses added yet.\nStart by adding your first expense.',
              icon: Icons.receipt_long_outlined,
              actionLabel: 'Add Expense',
              onAction: store.openAddExpense,
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.s16),
            itemCount: expenses.length,
            separatorBuilder: (_, _) =>
                const SizedBox(height: AppSpacing.s11),
            itemBuilder: (context, index) {
              final expense = expenses[index];
              return Dismissible(
                key: ValueKey(expense.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: AppSpacing.s20),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.error,
                    borderRadius: AppRadius.card,
                  ),
                  child: const Icon(Icons.delete_outline, color: Colors.white),
                ),
                onDismissed: (_) => store.deleteExpense(expense.id),
                child: ExpenseCard(
                  expense: expense,
                  label: store.labelFor(expense.labelId),
                  onTap: () => store.openExpenseDetail(expense.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
