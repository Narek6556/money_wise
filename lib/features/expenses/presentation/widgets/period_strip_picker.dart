import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/expenses/presentation/store/expense_store.dart';
import 'package:money_wise/features/expenses/presentation/widgets/calendar_picker_sheet.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise/shared/widgets/month_picker_sheet.dart';
import 'package:money_wise/shared/widgets/snap_strip.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:provider/provider.dart';

/// The Expenses date picker: one year laid out horizontally, a cell per day,
/// week or month depending on the active period. The centred cell is the
/// selected range, so scrolling picks it — same snapping, haptics and
/// centring as the Dashboard's month strip.
///
/// Above it sits the context line (which month/year the strip is showing)
/// with a "jump back to now" chip once the selection has drifted off today.
/// Tapping the context line — or the cell already selected — opens the full
/// picker, which is how the user reaches a different year.
class PeriodStripPicker extends HookWidget {
  const PeriodStripPicker({super.key});

  /// Cell widths per period, from the design.
  static const double _dayExtent = 62;
  static const double _weekExtent = 116;
  static const double _monthExtent = 134;

  /// Sized against the cell's three fixed line boxes (see [_StripCell]) with
  /// a few points spare, rather than left to whatever the font metrics work
  /// out to.
  static const double _stripHeight = 72;
  static const double _contextHeight = 26;

  @override
  Widget build(BuildContext context) {
    final store = context.read<ExpenseStore>();

    void openPicker() {
      final sheet = switch (store.period) {
        ExpensePeriod.month => MonthPickerSheet(
          selectedYear: store.selectedMonth.year,
          selectedMonthIndex: store.selectedMonth.month - 1,
          onSelect: store.jumpToMonth,
        ),
        ExpensePeriod.day => CalendarPickerSheet(
          initialYear: store.selectedDay.year,
          initialMonthIndex: store.selectedDay.month - 1,
          isHighlighted: (day) =>
              day.year == store.selectedDay.year &&
              day.month == store.selectedDay.month &&
              day.day == store.selectedDay.day,
          onSelectDay: store.jumpToDay,
        ),
        ExpensePeriod.week => CalendarPickerSheet(
          initialYear: store.selectedWeekStart.year,
          initialMonthIndex: store.selectedWeekStart.month - 1,
          isHighlighted: (day) =>
              !day.isBefore(store.selectedWeekStart) &&
              !day.isAfter(
                store.selectedWeekStart.add(const Duration(days: 6)),
              ),
          onSelectDay: store.jumpToWeek,
        ),
      };

      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: AppColors.surface,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheetBr),
        builder: (_) => sheet,
      );
    }

    return Observer(
      builder: (context) {
        final locale = context.locale.languageCode;
        final period = store.period;
        // Read here, inside the Observer, rather than in the itemBuilder
        // below: that closure runs during the list's layout, outside any
        // reactive context, so a read from there wouldn't be tracked and the
        // cells would keep whatever totals existed on the first frame —
        // which, since the year feed arrives asynchronously, is none.
        final totals = store.stripTotals;
        final extent = switch (period) {
          ExpensePeriod.day => _dayExtent,
          ExpensePeriod.week => _weekExtent,
          ExpensePeriod.month => _monthExtent,
        };

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: _contextHeight,
              child: _ContextRow(
                label: _contextLabel(store, locale),
                jumpLabel: store.isCurrentPeriod ? null : _jumpLabel(period),
                onTap: openPicker,
                onJump: store.jumpToToday,
              ),
            ),
            const SizedBox(height: AppSpacing.s8),
            SnapStrip(
              // A new key per period: the cells change width and count, and a
              // scroll offset measured in the old geometry means nothing in
              // the new one.
              key: ValueKey(period),
              itemExtent: extent,
              itemCount: store.stripItemCount,
              selectedIndex: store.stripSelectedIndex,
              height: _stripHeight,
              onSelected: store.selectStripIndex,
              onSelectedTapped: openPicker,
              itemBuilder: (context, index, selected) {
                final date = store.stripDateAt(index);
                return _StripCell(
                  caption: _caption(period, date, index, locale),
                  label: _label(period, date, locale),
                  amount: CurrencyFormatter.formatCompactNumber(
                    totals[index] ?? 0,
                  ),
                  selected: selected,
                );
              },
            ),
          ],
        );
      },
    );
  }

  static String _contextLabel(ExpenseStore store, String locale) {
    final format = DateFormat.yMMMM(locale);
    return switch (store.period) {
      ExpensePeriod.day => format.format(store.selectedDay),
      // The week's last day, so a week straddling a month reads as the month
      // it lands in — matching the design.
      ExpensePeriod.week => format.format(
        store.selectedWeekStart.add(const Duration(days: 6)),
      ),
      ExpensePeriod.month => '${store.selectedMonth.year}',
    };
  }

  static String _jumpLabel(ExpensePeriod period) => switch (period) {
    ExpensePeriod.day => LocaleKeys.expenses_jump_today.tr(),
    ExpensePeriod.week => LocaleKeys.expenses_jump_this_week.tr(),
    ExpensePeriod.month => LocaleKeys.expenses_jump_this_month.tr(),
  };

  static String _caption(
    ExpensePeriod period,
    DateTime date,
    int index,
    String locale,
  ) => switch (period) {
    ExpensePeriod.day => DateFormat.E(locale).format(date),
    ExpensePeriod.week => LocaleKeys.expenses_week_number.tr(
      args: ['${index + 1}'],
    ),
    ExpensePeriod.month => LocaleKeys.expenses_period_month.tr(),
  };

  static String _label(ExpensePeriod period, DateTime date, String locale) {
    switch (period) {
      case ExpensePeriod.day:
        return '${date.day}';
      case ExpensePeriod.week:
        final end = date.add(const Duration(days: 6));
        final start = DateFormat.MMMd(locale).format(date);
        return date.month == end.month
            ? '$start – ${end.day}'
            : '$start – ${DateFormat.MMMd(locale).format(end)}';
      case ExpensePeriod.month:
        return DateFormat.MMMM(locale).format(date);
    }
  }
}

class _ContextRow extends StatelessWidget {
  const _ContextRow({
    required this.label,
    required this.jumpLabel,
    required this.onTap,
    required this.onJump,
  });

  final String label;
  final String? jumpLabel;
  final VoidCallback onTap;
  final VoidCallback onJump;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.52,
              color: AppColors.muted,
            ),
          ),
        ),
        if (jumpLabel != null) ...[
          const SizedBox(width: 10),
          GestureDetector(
            onTap: onJump,
            behavior: HitTestBehavior.opaque,
            child: Container(
              height: 26,
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s12),
              decoration: BoxDecoration(
                color: AppColors.accent.withValues(alpha: 0.08),
                border: Border.all(
                  color: AppColors.accent.withValues(alpha: 0.22),
                ),
                borderRadius: const BorderRadius.all(Radius.circular(13)),
              ),
              child: Text(
                jumpLabel!,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.accent2,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// One day / week / month in the strip: caption, the range itself, and what
/// was spent in it. No implicit animation — the selected pill must be in
/// exactly one place per frame.
///
/// Every line pins its own `height`, so the cell is exactly
/// `2*7 + 13.2 + 3 + 18 + 3 + 12.6 ≈ 64` regardless of the font's own
/// metrics, and the strip can be sized around it without guessing.
class _StripCell extends StatelessWidget {
  const _StripCell({
    required this.caption,
    required this.label,
    required this.amount,
    required this.selected,
  });

  final String caption;
  final String label;
  final String amount;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 7),
        decoration: BoxDecoration(
          color: selected ? AppColors.fg : Colors.transparent,
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          boxShadow: selected ? AppShadows.pillDark : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              caption,
              maxLines: 1,
              overflow: TextOverflow.clip,
              style: TextStyle(
                fontSize: 11,
                height: 1.2,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.44,
                color: selected
                    ? Colors.white.withValues(alpha: 0.62)
                    : AppColors.faint,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.clip,
              style: TextStyle(
                fontSize: 15,
                height: 1.2,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                letterSpacing: -0.225,
                color: selected ? Colors.white : AppColors.fg,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(height: 3),
            Text(
              amount,
              maxLines: 1,
              overflow: TextOverflow.clip,
              style: TextStyle(
                fontSize: 10.5,
                height: 1.2,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.105,
                color: selected
                    ? Colors.white.withValues(alpha: 0.82)
                    : AppColors.muted,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
