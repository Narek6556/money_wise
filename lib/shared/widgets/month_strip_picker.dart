import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/shared/widgets/month_picker_sheet.dart';
import 'package:money_wise/shared/widgets/snap_strip.dart';
import 'package:money_wise_design_system/design_system.dart';

/// Horizontally scrollable strip of one year's twelve months: whichever month
/// sits under the centre of the viewport is the selected one, so the user
/// changes month by scrolling (or by tapping a neighbouring month, which
/// scrolls it to centre). A year rule sits above.
///
/// The strip deliberately stops at January and December. To move to another
/// year the user taps the year rule, or taps the month already selected —
/// either opens [MonthPickerSheet].
///
/// Dumb widget — no store access.
class MonthStripPicker extends HookWidget {
  const MonthStripPicker({
    super.key,
    required this.selectedMonth,
    required this.onMonthSelected,
  });

  final DateTime selectedMonth;
  final ValueChanged<DateTime> onMonthSelected;

  /// One month cell. Matches the design's `flex:0 0 134px` / `height:40px`.
  static const double _itemExtent = 134;
  static const double _stripHeight = 48;

  @override
  Widget build(BuildContext context) {
    final year = selectedMonth.year;
    final selectedIndex = selectedMonth.month - 1;
    final locale = context.locale.languageCode;

    void openYearPicker() {
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: AppColors.surface,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheetBr),
        builder: (_) => MonthPickerSheet(
          selectedYear: year,
          selectedMonthIndex: selectedIndex,
          onSelect: (pickedYear, pickedMonthIndex) =>
              onMonthSelected(DateTime(pickedYear, pickedMonthIndex + 1)),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _YearRule(year: year, onTap: openYearPicker),
        const SizedBox(height: AppSpacing.s12),
        SnapStrip(
          itemExtent: _itemExtent,
          itemCount: 12,
          selectedIndex: selectedIndex,
          height: _stripHeight,
          onSelected: (index) => onMonthSelected(DateTime(year, index + 1)),
          onSelectedTapped: openYearPicker,
          itemBuilder: (context, index, selected) => _MonthCell(
            label: DateFormat.MMMM(locale).format(DateTime(year, index + 1)),
            selected: selected,
          ),
        ),
      ],
    );
  }
}

class _YearRule extends StatelessWidget {
  const _YearRule({required this.year, required this.onTap});

  final int year;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const _Rule(),
          const SizedBox(width: AppSpacing.s12),
          Text(
            '$year',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.52,
              color: AppColors.muted,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(width: AppSpacing.s12),
          const _Rule(),
        ],
      ),
    );
  }
}

class _Rule extends StatelessWidget {
  const _Rule();

  @override
  Widget build(BuildContext context) =>
      Container(width: 40, height: 1, color: AppColors.border);
}

/// A single month. Deliberately free of implicit animation: the pill has to
/// be in exactly one place at a time, and cross-fading it between cells left
/// a ghost of it lingering on the month just left behind.
class _MonthCell extends StatelessWidget {
  const _MonthCell({required this.label, required this.selected});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s4),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.surface : Colors.transparent,
          borderRadius: AppRadius.card,
          boxShadow: selected ? AppShadows.pill : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            letterSpacing: -0.14,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? AppColors.fg : AppColors.faint,
          ),
        ),
      ),
    );
  }
}
