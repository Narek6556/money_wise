import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise_design_system/design_system.dart';

@RoutePage()
class LabelsPage extends HookWidget {
  const LabelsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Labels')),
      body: const EmptyState(
        message: 'Label management is coming soon.',
        icon: Icons.label_outline,
      ),
    );
  }
}
