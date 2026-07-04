import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise_design_system/design_system.dart';

@RoutePage()
class AnalyticsPage extends HookWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(LocaleKeys.analytics_title.tr())),
      body: EmptyState(
        message: LocaleKeys.analytics_coming_soon.tr(),
        icon: Icons.bar_chart_outlined,
      ),
    );
  }
}
