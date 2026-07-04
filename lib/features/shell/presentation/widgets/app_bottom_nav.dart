import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// Custom translucent bottom navigation for the app shell. Dumb widget —
/// receives the active index and a selection callback.
class AppBottomNav extends HookWidget {
  const AppBottomNav({
    super.key,
    required this.activeIndex,
    required this.onTabSelected,
  });

  final int activeIndex;
  final ValueChanged<int> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      (
        icon: PhosphorIconsRegular.house,
        activeIcon: PhosphorIconsFill.house,
        label: LocaleKeys.nav_home.tr(),
      ),
      (
        icon: PhosphorIconsRegular.receipt,
        activeIcon: PhosphorIconsFill.receipt,
        label: LocaleKeys.nav_expenses.tr(),
      ),
      (
        icon: PhosphorIconsRegular.chartBar,
        activeIcon: PhosphorIconsFill.chartBar,
        label: LocaleKeys.nav_analytics.tr(),
      ),
    ];

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          height: 84,
          padding: const EdgeInsets.fromLTRB(AppSpacing.s30, AppSpacing.s9, AppSpacing.s30, 0),
          decoration: const BoxDecoration(
            color: Color(0xD0FAFAFD), // AppColors.surface at ~82% opacity
            border: Border(top: BorderSide(color: AppColors.border)),
          ),
          child: Stack(
            children: [
              Row(
                children: [
                  for (var i = 0; i < tabs.length; i++)
                    Expanded(
                      child: _NavTab(
                        icon: activeIndex == i ? tabs[i].activeIcon : tabs[i].icon,
                        label: tabs[i].label,
                        active: activeIndex == i,
                        onTap: () => onTabSelected(i),
                      ),
                    ),
                ],
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  margin: const EdgeInsets.only(bottom: AppSpacing.s9),
                  width: 128,
                  height: 5,
                  decoration: BoxDecoration(
                    color: AppColors.fg.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavTab extends HookWidget {
  const _NavTab({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.fg : AppColors.faint;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 23, color: color),
          const SizedBox(height: AppSpacing.s4),
          Text(label, style: AppTextStyles.tabLabel.copyWith(color: color)),
        ],
      ),
    );
  }
}
