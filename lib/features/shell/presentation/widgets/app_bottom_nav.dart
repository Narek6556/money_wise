import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:money_wise/config/di/injection.dart';
import 'package:money_wise/config/router/app_navigator.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// Floating translucent bottom navigation for the app shell, styled after
/// iOS's rounded tab bar. Dumb widget — receives the active index and a
/// selection callback. Also registers its [tabsRouter] with [AppNavigator]
/// so stores can switch tabs (e.g. Dashboard's "see all") without holding
/// a BuildContext.
class AppBottomNav extends HookWidget {
  const AppBottomNav({
    super.key,
    required this.activeIndex,
    required this.onTabSelected,
    required this.tabsRouter,
  });

  final int activeIndex;
  final ValueChanged<int> onTabSelected;
  final TabsRouter tabsRouter;

  /// Icon (22) + gap (4) + the label's pinned line box (12.6) = 38.6, so 40
  /// fits with a little spare. [_NavTab] fixes that line height rather than
  /// leaving the bar's height hostage to the font's own metrics.
  static const _contentHeight = 40.0;
  static const _verticalPadding = AppSpacing.s6;

  /// Total vertical space this nav occupies, safe-area inclusive.
  /// Tab pages with an `extendBody: true` shell (content draws behind the
  /// nav) should pad their own floating action button by this much so it
  /// keeps floating above the bar instead of sinking behind it.
  static double reservedHeight(BuildContext context) =>
      _contentHeight +
      _verticalPadding * 2 +
      MediaQuery.paddingOf(context).bottom;

  @override
  Widget build(BuildContext context) {
    final appNavigator = getIt<AppNavigator>();
    useEffect(() {
      appNavigator.registerShellTabs(tabsRouter);
      return () => appNavigator.unregisterShellTabs(tabsRouter);
    }, [tabsRouter]);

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

    // The home-indicator inset lives *inside* the bar, so the fill and its
    // top border still run to the very bottom of the screen while the tabs
    // themselves sit clear of the indicator.
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xD0FAFAFD),
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      padding: EdgeInsets.fromLTRB(
        AppSpacing.s16,
        _verticalPadding,
        AppSpacing.s16,
        _verticalPadding + bottomInset,
      ),
      child: SizedBox(
        height: _contentHeight,
        child: Row(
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
    final controller = useAnimationController(
      duration: const Duration(milliseconds: 260),
    );
    final scale = useMemoized(
      () => TweenSequence<double>([
        TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.82), weight: 40),
        TweenSequenceItem(tween: Tween(begin: 0.82, end: 1.0), weight: 60),
      ]).animate(CurvedAnimation(parent: controller, curve: Curves.easeOut)),
      [controller],
    );

    useEffect(() {
      if (active) controller.forward(from: 0);
      return null;
    }, [active]);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: ScaleTransition(
        scale: scale,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 22, color: color),
            const SizedBox(height: AppSpacing.s4),
            Text(
              label,
              style: AppTextStyles.tabLabel.copyWith(
                color: color,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
