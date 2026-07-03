# Feature: Dashboard

The Dashboard is the app's home screen and primary entry point. It shows a full monthly summary — income, expenses, savings — and surfaces the most recent expenses for the selected month.

---

## Screens

- `DashboardPage` (Home tab)

---

## Responsibilities

- Display current month selector (navigate between months)
- Show expected income
- Show actual income as a list of `IncomeEntry` records (add/remove inline)
- Show total expenses for the selected month
- Show savings — estimated (from expected income) or actual (from income entries), whichever applies
- Show savings goal progress bar if a goal is set
- Show label filter chips — "All" + one chip per label used in the month
- Show last 10–15 expenses filtered by the active label selection
- "See all" link → navigates to Expenses screen
- Floating "+ Add Expense" button

---

## Layout

```
June 2026

Expected Income      700,000 AMD
Actual Income        720,000 AMD
  + Salary           650,000 AMD  [remove]
  + Freelance         70,000 AMD  [remove]
  + Add Income
Total Expenses       510,000 AMD
Savings              210,000 AMD
Savings Goal         300,000 AMD  ▓▓▓▓▓▓░░░░  70%

Labels
  [All]  [Food]  [Transport]  [Mortgage]  [Entertainment]

Recent Expenses (up to 15)
  Coffee — 2,000 AMD — Food — June 28
  Taxi   — 1,500 AMD — Transport — June 27
  ...
  See all →

                         [+ Add Expense]
```

---

## Label Filter Behavior

- Default selection is **All** (shows all expenses)
- Tapping a label chip filters the expense list to that label only
- Only one label active at a time
- Tapping the active label again resets to All

---

## Savings Display Logic

| Condition | Displayed value |
|---|---|
| No actual income entries | Estimated Savings = Expected Income − Total Expenses |
| At least one actual income entry exists | Actual Savings = Actual Income − Total Expenses |

---

## Savings Goal Indicator

- Shown only if a savings goal is set for the month
- Progress = `Actual Savings / Savings Goal × 100`
- If savings exceed the goal → show positive completion state
- If no goal is set → indicator hidden entirely

---

## Architecture

**Service:** `DashboardService`

- Combines `ExpenseService`, `IncomeService`, and `LabelService` streams via `Rx.combineLatest`
- Emits a single `DashboardState` (or equivalent) with all computed values
- No own data layer — pure aggregation

**Store:** `DashboardStore`

- Subscribes to `DashboardService`
- Holds `ObservableList<Expense>` for the recent expense list
- Holds observable for active label filter selection
- Computed: filtered expense list based on active label

**Page:** `DashboardPage` (HookWidget + Provider)

---

## Empty States

| Condition | Message | CTA |
|---|---|---|
| No expenses | "No expenses added yet. Start by adding your first expense." | Add Expense |
| No income set | "Add expected income to estimate your monthly savings." | Add Income |

---

## Navigation

- "+ Add Expense" → `AddExpensePage`
- "See all" → `ExpenseListPage`
- Tapping income area → `MonthlyIncomePage`
- Tapping a label on expense card → filtered `ExpenseListPage`
