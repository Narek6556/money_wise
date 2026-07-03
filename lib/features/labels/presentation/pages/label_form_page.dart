import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise_design_system/design_system.dart';

@RoutePage()
class LabelFormPage extends HookWidget {
  const LabelFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Label')),
      body: const EmptyState(
        message: 'Label creation is coming soon.',
        icon: Icons.new_label_outlined,
      ),
    );
  }
}
