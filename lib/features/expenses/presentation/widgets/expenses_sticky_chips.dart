import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/expenses/presentation/store/expense_store.dart';
import 'package:money_wise/features/expenses/presentation/widgets/expenses_category_chips.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:provider/provider.dart';

/// Category chips, pinned to the top of the list once scrolled up to it —
/// they scroll normally until they reach the top, then stick there while the
/// list keeps scrolling underneath. Collapses to nothing when there are no
/// expenses (the chips have nothing to filter).
class ExpensesStickyChips extends HookWidget {
  const ExpensesStickyChips({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<ExpenseStore>();
    return Observer(
      builder: (context) {
        if (!store.hasExpenses) {
          return const SliverToBoxAdapter(child: SizedBox.shrink());
        }
        return SliverPersistentHeader(
          pinned: true,
          delegate: _StickyChipsDelegate(),
        );
      },
    );
  }
}

class _StickyChipsDelegate extends SliverPersistentHeaderDelegate {
  static const double _height = 50;

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: AppColors.bg,
      alignment: Alignment.center,
      child: const ExpensesCategoryChips(),
    );
  }

  @override
  bool shouldRebuild(covariant _StickyChipsDelegate oldDelegate) => false;
}
