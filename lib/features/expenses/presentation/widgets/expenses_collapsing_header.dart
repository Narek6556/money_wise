import 'dart:ui' show lerpDouble;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:money_wise/features/expenses/presentation/widgets/period_navigator.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise_design_system/design_system.dart';

/// Pinned, collapsing "Expenses" title + [PeriodNavigator]. Expanded, the
/// title sits large with the nav centered below it (matching the page's
/// original layout); as the user scrolls past [_expandedHeight], the large
/// title crossfades into a compact one and the nav slides up and right to
/// dock at the title row's right edge — both driven directly off scroll
/// position, not a separate animation controller.
class ExpensesCollapsingHeader extends StatelessWidget {
  const ExpensesCollapsingHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPersistentHeader(
      pinned: true,
      delegate: _CollapsingHeaderDelegate(),
    );
  }
}

class _CollapsingHeaderDelegate extends SliverPersistentHeaderDelegate {
  static const double _expandedHeight = 108;
  static const double _collapsedHeight = 56;
  static const double _sidePadding = AppSpacing.s18;

  static const double _expandedTitleTop = 8;
  static const double _expandedTitleHeight = 40;
  static const double _navHeight = 32;
  static const double _compactTitleHeight = 29;

  static const _compactTitleStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    color: AppColors.fg,
  );

  @override
  double get minExtent => _collapsedHeight;

  @override
  double get maxExtent => _expandedHeight;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final range = maxExtent - minExtent;
    final t = range <= 0 ? 1.0 : (shrinkOffset / range).clamp(0.0, 1.0);

    final collapsedTitleTop = (minExtent - _compactTitleHeight) / 2;
    final collapsedNavTop = (minExtent - _navHeight) / 2;
    final expandedNavTop = _expandedTitleTop + _expandedTitleHeight + AppSpacing.s16;

    return Container(
      color: AppColors.bg,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final navLeft = lerpDouble(_sidePadding, constraints.maxWidth * 0.5, t)!;
          final navTop = lerpDouble(expandedNavTop, collapsedNavTop, t)!;

          return Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Positioned(
                top: _expandedTitleTop,
                left: _sidePadding,
                child: Opacity(
                  opacity: 1 - t,
                  child: Text(
                    LocaleKeys.expenses_title.tr(),
                    style: AppTextStyles.pageTitle.copyWith(color: AppColors.fg),
                  ),
                ),
              ),
              Positioned(
                top: collapsedTitleTop,
                left: _sidePadding,
                child: Opacity(
                  opacity: t,
                  child: Text(
                    LocaleKeys.expenses_title.tr(),
                    style: _compactTitleStyle,
                  ),
                ),
              ),
              Positioned(
                top: navTop,
                left: navLeft,
                right: _sidePadding,
                child: const PeriodNavigator(),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _CollapsingHeaderDelegate oldDelegate) => false;
}
