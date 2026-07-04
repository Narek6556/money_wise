import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/config/di/injection.dart';
import 'package:money_wise/config/router/app_router.gr.dart';
import 'package:money_wise/core/preferences/user_preferences_service.dart';
import 'package:money_wise_design_system/design_system.dart';

@RoutePage()
class OnboardingPage extends HookWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final prefs = useMemoized(() => getIt<UserPreferencesService>());

    Future<void> getStarted() async {
      await prefs.setOnboardingComplete(true);
      if (context.mounted) {
        await context.router.replaceAll([const ShellRoute()]);
      }
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.s38),
              const Icon(
                Icons.account_balance_wallet_outlined,
                size: 64,
                color: AppColors.accent,
              ),
              const SizedBox(height: AppSpacing.s20),
              Text(
                LocaleKeys.onboarding_welcome.tr(),
                style: AppTextStyles.monthLabel,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.s8),
              Text(
                LocaleKeys.onboarding_subtitle.tr(),
                style:
                    AppTextStyles.expenseDesc.copyWith(color: AppColors.muted),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              FilledButton(
                onPressed: getStarted,
                child: Text(LocaleKeys.onboarding_get_started.tr()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
