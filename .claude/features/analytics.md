# Feature: Analytics

Analytics gives the user a monthly spending breakdown by label and a savings rate overview. It has no own data layer — it derives everything from `ExpenseService` and `IncomeService`.

---

## Screens

- `AnalyticsPage` (Analytics tab)

---

## Content

### Monthly Summary Card

```
Income         720,000 AMD
Expenses       510,000 AMD
Savings        210,000 AMD
Savings Rate    29%
```

Formula:
```
Savings Rate = Actual Savings / Actual Income × 100
```

If no actual income entries exist, use Expected Income in the denominator.

---

### Spending by Label

Ranked list + bar or donut chart:

```
Mortgage      267,000 AMD   52%
Food          120,000 AMD   23%
Transport      40,000 AMD    8%
Entertainment  35,000 AMD    7%
Other          48,000 AMD   10%
```

Formulas:
```
Label Total      = sum of Expense.amount where labelId matches, in month
Label Percentage = Label Total / Total Expenses × 100
```

Tapping a label → navigates to `ExpenseListPage` filtered by that label.

---

### Insight Copy

Auto-generated text below the chart:

- "Your biggest expense this month was Mortgage."
- "You spent 120,000 AMD on Food."
- "You saved 29% of your actual income."
- "Food took 23% of your total monthly expenses."

Rules:
- "Biggest expense" = label with highest total
- Only show insights for labels that have at least one expense
- If savings are negative: "You spent more than your income this month."

---

## Month Selector

Analytics respects the same month selection as the Dashboard. User can navigate between months to compare.

---

## Architecture

**No data layer.** Analytics is a pure consumer.

**Layer:** `features/analytics/`

```
analytics/
├── domain/
│   └── analytics_service.dart     # combines ExpenseService + IncomeService streams
└── presentation/
    ├── pages/
    │   └── analytics_page.dart
    ├── store/
    │   └── analytics_store.dart
    └── widgets/
        ├── label_breakdown_chart.dart
        └── monthly_summary_card.dart
```

**`AnalyticsService` exposes:**
- `analytics$(String month)` → `Stream<AnalyticsSummary>` — combines expense + income streams via `Rx.combineLatest2`, emits computed breakdown
- `AnalyticsSummary` contains: totalIncome, totalExpenses, savings, savingsRate, `List<LabelBreakdown>`
- `LabelBreakdown` contains: label, total, percentage

**`AnalyticsStore`:**
- Subscribes to `AnalyticsService.analytics$(month)`
- Holds `@readonly ObservableList<LabelBreakdown> _breakdown`
- Holds `@readonly AnalyticsSummary? _summary`

---

## Navigation Out

- Tapping a label in the breakdown → `context.router.push(ExpenseListRoute(labelId: id, month: month))`
