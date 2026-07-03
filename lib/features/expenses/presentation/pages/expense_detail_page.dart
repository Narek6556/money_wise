import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise_design_system/design_system.dart';

@RoutePage()
class ExpenseDetailPage extends HookWidget {
  const ExpenseDetailPage({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expense')),
      body: const EmptyState(
        message: 'Editing an expense is coming soon.',
        icon: Icons.edit_outlined,
      ),
    );
  }
}
