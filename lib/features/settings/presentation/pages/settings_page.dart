import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/config/router/app_router.gr.dart';

@RoutePage()
class SettingsPage extends HookWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(LocaleKeys.settings_title.tr())),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.label_outline),
            title: Text(LocaleKeys.settings_manage_labels.tr()),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.router.push(const LabelsRoute()),
          ),
        ],
      ),
    );
  }
}
