import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/expenses/presentation/store/expense_store.dart';
import 'package:money_wise/features/expenses/presentation/widgets/expenses_category_chips.dart';
import 'package:money_wise/features/expenses/presentation/widgets/period_strip_picker.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:provider/provider.dart';

/// The date strip and category chips, pinned to the top of the Expenses list.
/// They stay put while the list scrolls under them — the Day/Week/Month
/// switch above scrolls away instead, since it's set once and then left
/// alone, whereas these two are what the user reaches for while reading the
/// list.
class ExpensesPinnedHeader extends HookWidget {
  const ExpensesPinnedHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<ExpenseStore>();
    return Observer(
      builder: (context) => SliverPersistentHeader(
        pinned: true,
        delegate: _PinnedHeaderDelegate(showChips: store.hasExpenses),
      ),
    );
  }
}

class _PinnedHeaderDelegate extends SliverPersistentHeaderDelegate {
  const _PinnedHeaderDelegate({required this.showChips});

  /// The chips collapse away with nothing to filter, which changes how tall
  /// the pinned block is.
  final bool showChips;

  /// Context line + gap + strip, i.e. all of [PeriodStripPicker].
  static const double _stripBlock = 106;
  static const double _chipsBlock = 34;
  static const double _topPadding = AppSpacing.s6;
  static const double _chipsGap = AppSpacing.s14;
  static const double _bottomPadding = 10;

  double get _extent =>
      _topPadding +
      _stripBlock +
      (showChips ? _chipsGap + _chipsBlock : 0) +
      _bottomPadding;

  @override
  double get minExtent => _extent;

  @override
  double get maxExtent => _extent;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      // Opaque: the list scrolls underneath this.
      color: AppColors.bg,
      padding: const EdgeInsets.only(
        top: _topPadding,
        bottom: _bottomPadding,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const PeriodStripPicker(),
          if (showChips) ...[
            const SizedBox(height: _chipsGap),
            const ExpensesCategoryChips(),
          ],
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _PinnedHeaderDelegate oldDelegate) =>
      oldDelegate.showChips != showChips;
}
