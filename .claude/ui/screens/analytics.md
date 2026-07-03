# Screen: Analytics

## Purpose

Monthly spending breakdown by label plus a savings rate summary. Read-only — no mutations. Helps the user understand where money went and whether the month was financially healthy.

---

## Layout

```
SafeArea
└── CustomScrollView
    ├── SliverAppBar (title = "Analytics")
    ├── SliverToBoxAdapter — MonthSelector
    ├── SliverToBoxAdapter — MonthlySummaryRow
    ├── SliverToBoxAdapter — LabelBreakdownChart (bar or donut)
    ├── SliverList — LabelBreakdownList
    └── SliverToBoxAdapter — InsightText
```

---

## State variations

### Loading
- Skeleton shimmer on summary row and chart area

### Empty (no expenses)
```
EmptyState(
  message: 'No data for this month yet.',
  actionLabel: 'Add Expense',
  onAction: () => context.router.push(AddExpenseRoute()),
)
```
Chart and breakdown list hidden entirely.

### No actual income (only expected)
- Summary row shows estimated savings (with "Est." label)
- Savings Rate calculated from expected income
- Note shown below summary: "Savings rate based on expected income."

### Populated
- All sections visible
- Insight text shown at the bottom

---

## MonthlySummaryRow

4 chips in a horizontal row:

```
┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐
│  Income  │ │ Expenses │ │ Savings  │ │  Rate    │
│ 720K AMD │ │ 510K AMD │ │ 210K AMD │ │   29%    │
└──────────┘ └──────────┘ └──────────┘ └──────────┘
```

- Uses `formatAmdCompact()` for amounts
- Savings chip uses `AppColors.positive/negative/neutral` tint
- Rate chip uses same semantic coloring as Savings

---

## LabelBreakdownChart

- Horizontal bar chart (preferred) or donut — implement whichever is simpler first
- Each bar colored with the label's color
- Shows label name, AMD amount, and percentage
- Bars ordered by descending total
- Chart is non-interactive (tapping on bar = same as tapping list row below)

No third-party chart library in MVP — implement with `CustomPainter`. The chart is simple enough (horizontal bars with fixed widths) to not need fl_chart or charts_flutter.

---

## LabelBreakdownList

Ranked list below the chart:

```
[● Mortgage]    267,000 AMD    52%    →
[● Food]        120,000 AMD    23%    →
[● Transport]    40,000 AMD     8%    →
[● Entertainment] 35,000 AMD   7%    →
[● Other]        48,000 AMD   10%    →
```

- Colored dot matches label color
- Right arrow icon (`Icons.chevron_right`)
- Tapping a row → `context.router.push(ExpenseListRoute(labelId: label.id, month: month))`

---

## InsightText

1–2 lines of auto-generated copy at the bottom, neutral tone:

```dart
String buildInsight(AnalyticsSummary summary) {
  final biggest = summary.breakdown.first;
  final savingsLine = summary.savings > 0
      ? 'You saved ${formatAmdCompact(summary.savings)} this month.'
      : summary.savings < 0
          ? 'You spent more than your income this month.'
          : 'You spent exactly your income this month.';

  return '${biggest.label.name} was your largest expense at ${biggest.percentage.round()}% of total spending. $savingsLine';
}
```

Shown in `AppTextStyles.body` with `AppColors.textSecondary` — calm, not alarming.

---

## Key interactions

| Interaction | Result |
|---|---|
| Swipe month selector | Change month, all data reloads |
| Tap label row | Push `ExpenseListRoute` filtered by that label |
| Tap chart bar | Same as tapping the list row for that label |

---

## Store observables consumed (AnalyticsStore)

```dart
store.selectedMonth        // String
store.summary              // AnalyticsSummary? (null while loading)
store.breakdown            // ObservableList<LabelBreakdown>
store.isLoading            // bool
store.hasData              // bool (computed — breakdown.isNotEmpty)
store.insightText          // String (computed)
```

`AnalyticsSummary` contains:
```dart
class AnalyticsSummary {
  final int totalIncome;
  final int totalExpenses;
  final int savings;
  final double savingsRate;
  final bool savingsIsEstimated;
  final List<LabelBreakdown> breakdown;
}

class LabelBreakdown {
  final Label label;
  final int total;
  final double percentage;
}
```
