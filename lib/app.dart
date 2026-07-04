import 'package:easy_localization/easy_localization.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/config/di/injection.dart';
import 'package:money_wise/config/router/app_router.dart';
import 'package:money_wise_design_system/design_system.dart';

class App extends HookWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final router = useMemoized(() => getIt<AppRouter>());
    return MaterialApp.router(
      title: LocaleKeys.app_title.tr(),
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      routerConfig: router.config(),
    );
  }
}
