import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/dashboard/presentation/store/dashboard_store.dart';
import 'package:money_wise/shared/widgets/app_fab.dart';
import 'package:provider/provider.dart';

/// Add-expense FAB, hidden when viewing a future month.
class DashboardFab extends HookWidget {
  const DashboardFab({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<DashboardStore>();
    return Observer(
      builder: (context) => store.isFutureMonth
          ? const SizedBox.shrink()
          : AppFab(onTap: store.openAddExpense),
    );
  }
}
