import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/config/di/injection.dart';
import 'package:money_wise/config/router/app_router.gr.dart';
import 'package:money_wise/features/expenses/presentation/store/expense_store.dart';
import 'package:money_wise/features/expenses/presentation/widgets/expenses_collapsing_header.dart';
import 'package:money_wise/features/expenses/presentation/widgets/expenses_list.dart';
import 'package:money_wise/features/expenses/presentation/widgets/expenses_sticky_chips.dart';
import 'package:money_wise/features/expenses/presentation/widgets/period_segmented_control.dart';
import 'package:money_wise/features/expenses/presentation/widgets/period_total_row.dart';
import 'package:money_wise/shared/domain/models/nav_event.dart';
import 'package:money_wise/shared/widgets/app_fab.dart';
import 'package:money_wise/shared/widgets/top_toast.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:provider/provider.dart';

@RoutePage()
class ExpensesListPage extends HookWidget {
  const ExpensesListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider<ExpenseStore>(
      create: (_) => getIt<ExpenseStore>(),
      dispose: (_, store) => store.dispose(),
      child: const _ExpensesListView(),
    );
  }
}

class _ExpensesListView extends HookWidget {
  const _ExpensesListView();

  @override
  Widget build(BuildContext context) {
    final store = context.read<ExpenseStore>();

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
          case NavOpenExpectedIncomeSheet():
            break;
          case NavOpenAddIncomeEntrySheet():
            break;
          case NavOpenExpenseList():
            break;
          case NavOpenSavingsGoalSheet():
            break;
        }
      });
      return sub.cancel;
    }, [store]);

    useEffect(() {
      final sub = store.errors$.listen((msg) {
        if (context.mounted) showTopToast(context, msg.tr());
      });
      return sub.cancel;
    }, [store]);

    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: AppFab(
        onTap: store.openAddExpense,
        label: LocaleKeys.expenses_add_expense.tr(),
      ),
      body: const SafeArea(
        child: CustomScrollView(
          slivers: [
            ExpensesCollapsingHeader(),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.s18,
                  14,
                  AppSpacing.s18,
                  12,
                ),
                child: PeriodSegmentedControl(),
              ),
            ),
            ExpensesStickyChips(),
            SliverToBoxAdapter(child: SizedBox(height: 10)),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.s18),
                child: PeriodTotalRow(),
              ),
            ),
            ExpensesList(),
          ],
        ),
      ),
    );
  }
}
