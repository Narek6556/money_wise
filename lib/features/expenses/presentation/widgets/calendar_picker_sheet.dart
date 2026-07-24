import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// Bottom sheet for picking a day: a month header with prev/next arrows and
/// a day grid. Used for both the "Day" period (single-day selection) and
/// the "Week" period (tapping any day selects that whole week) — the caller
/// decides highlighting/selection semantics via [isHighlighted]/[onSelectDay].
class CalendarPickerSheet extends HookWidget {
  const CalendarPickerSheet({
    super.key,
    required this.initialYear,
    required this.initialMonthIndex,
    required this.isHighlighted,
    required this.onSelectDay,
  });

  final int initialYear;

  /// 0-based (January == 0).
  final int initialMonthIndex;

  final bool Function(DateTime day) isHighlighted;
  final ValueChanged<DateTime> onSelectDay;

  static const _weekdayLabels = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

  @override
  Widget build(BuildContext context) {
    final browsingYear = useState(initialYear);
    final browsingMonthIndex = useState(initialMonthIndex);
    final locale = context.locale.languageCode;

    void prevMonth() {
      if (browsingMonthIndex.value == 0) {
        browsingMonthIndex.value = 11;
        browsingYear.value--;
      } else {
        browsingMonthIndex.value--;
      }
    }

    void nextMonth() {
      if (browsingMonthIndex.value == 11) {
        browsingMonthIndex.value = 0;
        browsingYear.value++;
      } else {
        browsingMonthIndex.value++;
      }
    }

    final calLabel = DateFormat.yMMMM(locale).format(
      DateTime(browsingYear.value, browsingMonthIndex.value + 1),
    );
    final firstOfMonth =
        DateTime(browsingYear.value, browsingMonthIndex.value + 1);
    final daysInMonth =
        DateTime(browsingYear.value, browsingMonthIndex.value + 2, 0).day;
    final leadingBlanks = firstOfMonth.weekday % 7;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 5,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: AppColors.border2,
              borderRadius: BorderRadius.circular(2.5),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _PickerNavCircleButton(
                icon: PhosphorIconsRegular.caretLeft,
                onTap: prevMonth,
              ),
              Text(
                calLabel,
                style: AppTextStyles.sheetTitle.copyWith(color: AppColors.fg),
              ),
              _PickerNavCircleButton(
                icon: PhosphorIconsRegular.caretRight,
                onTap: nextMonth,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              for (final label in _weekdayLabels)
                Expanded(
                  child: Center(
                    child: Text(
                      label,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.faint,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: leadingBlanks + daysInMonth,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 5,
              crossAxisSpacing: 5,
              mainAxisExtent: 40,
            ),
            itemBuilder: (context, index) {
              if (index < leadingBlanks) return const SizedBox.shrink();
              final day = index - leadingBlanks + 1;
              final date =
                  DateTime(browsingYear.value, browsingMonthIndex.value + 1, day);
              final active = isHighlighted(date);
              return GestureDetector(
                onTap: () {
                  onSelectDay(date);
                  Navigator.of(context).pop();
                },
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: active ? AppColors.fg : AppColors.surface,
                    border: Border.all(
                      color: active ? AppColors.fg : AppColors.border,
                    ),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Text(
                    '$day',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      color: active ? Colors.white : AppColors.fg,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _PickerNavCircleButton extends HookWidget {
  const _PickerNavCircleButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.surface,
          border: Border.all(color: AppColors.border),
        ),
        child: Icon(icon, size: 13, color: AppColors.fgSoft),
      ),
    );
  }
}
