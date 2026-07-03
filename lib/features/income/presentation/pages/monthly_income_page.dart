import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise_design_system/design_system.dart';

@RoutePage()
class MonthlyIncomePage extends HookWidget {
  const MonthlyIncomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Monthly Income')),
      body: const EmptyState(
        message: 'Expected income, savings goal, and income entries go here.',
        icon: Icons.payments_outlined,
      ),
    );
  }
}
