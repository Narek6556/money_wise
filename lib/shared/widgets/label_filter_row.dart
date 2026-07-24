import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/shared/domain/models/label.dart';
import 'package:money_wise_design_system/design_system.dart';

/// Horizontal scrolling row of label filter chips, with a leading "All"
/// chip. Shared by the Dashboard's recent-expenses section and the Expenses
/// list's category filter.
class LabelFilterRow extends HookWidget {
  const LabelFilterRow({
    super.key,
    required this.allLabel,
    required this.labels,
    required this.activeLabelId,
    required this.onSelect,
  });

  final String allLabel;
  final List<Label> labels;
  final int? activeLabelId;
  final ValueChanged<int?> onSelect;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 34,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s18),
        children: [
          LabelChip(
            label: allLabel,
            active: activeLabelId == null,
            onTap: () => onSelect(null),
          ),
          for (final label in labels) ...[
            const SizedBox(width: AppSpacing.s8),
            LabelChip(
              label: label.name,
              active: activeLabelId == label.id,
              color: AppColors.fromHex(label.color),
              onTap: () => onSelect(label.id),
            ),
          ],
        ],
      ),
    );
  }
}

/// Single pill chip used in [LabelFilterRow] — plain dark fill when it's the
/// "All" chip and active, tinted with its label color otherwise. Named
/// `LabelChip` (not `FilterChip`) to avoid clashing with Material's own
/// `FilterChip` widget.
class LabelChip extends HookWidget {
  const LabelChip({
    super.key,
    required this.label,
    required this.active,
    required this.onTap,
    this.color,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final isAllChip = color == null;
    final background = active
        ? (isAllChip ? AppColors.fg : color!.withValues(alpha: 0.15))
        : AppColors.surface;
    final border = active && !isAllChip ? color! : AppColors.border;
    final textColor = active && isAllChip ? Colors.white : AppColors.fg;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppAnim.chipPress,
        curve: AppAnim.ease,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: background,
          border: Border.all(color: isAllChip && active ? background : border),
          borderRadius: AppRadius.chipBr,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!isAllChip) ...[
              Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(shape: BoxShape.circle, color: color),
              ),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: AppTextStyles.chipLabel.copyWith(color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}
