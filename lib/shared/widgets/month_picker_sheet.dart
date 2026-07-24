import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// Bottom sheet for picking a month: a year header with prev/next arrows
/// and a 3-column grid of the twelve months. Shared by the Dashboard's
/// month selector and the Expenses list's month period picker.
class MonthPickerSheet extends HookWidget {
  const MonthPickerSheet({
    super.key,
    required this.selectedYear,
    required this.selectedMonthIndex,
    required this.onSelect,
  });

  /// The currently-applied selection, used to highlight a cell.
  final int selectedYear;

  /// 0-based (January == 0), matching [DateTime.month] - 1.
  final int selectedMonthIndex;

  final void Function(int year, int monthIndex) onSelect;

  @override
  Widget build(BuildContext context) {
    final browsingYear = useState(selectedYear);
    final locale = context.locale.languageCode;
    final months = [
      for (var i = 0; i < 12; i++)
        DateFormat.MMM(locale).format(DateTime(2000, i + 1)),
    ];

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
                onTap: () => browsingYear.value--,
              ),
              Text(
                '${browsingYear.value}',
                style: AppTextStyles.sheetTitle.copyWith(color: AppColors.fg),
              ),
              _PickerNavCircleButton(
                icon: PhosphorIconsRegular.caretRight,
                onTap: () => browsingYear.value++,
              ),
            ],
          ),
          const SizedBox(height: 18),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 12,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              mainAxisExtent: 52,
            ),
            itemBuilder: (context, index) {
              final active = browsingYear.value == selectedYear &&
                  index == selectedMonthIndex;
              return GestureDetector(
                onTap: () {
                  onSelect(browsingYear.value, index);
                  Navigator.of(context).pop();
                },
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: active ? AppColors.fg : AppColors.surface,
                    border: Border.all(
                      color: active ? AppColors.fg : AppColors.border,
                    ),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Text(
                    months[index],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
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
