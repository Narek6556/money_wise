# Screen: Dashboard (Home)

## Purpose

Primary screen. Shows the selected month's financial summary and the most recent expenses. The user lands here after every action.

---

## Layout (top to bottom)

```
SafeArea
└── CustomScrollView
    ├── SliverAppBar (pinned, title = "MoneyWise", actions = [SettingsIcon])
    ├── SliverToBoxAdapter — MonthSelector
    ├── SliverToBoxAdapter — IncomeSection
    │   ├── ExpectedIncomeCard
    │   ├── ActualIncomeSection
    │   │   ├── ActualIncomeTotalRow
    │   │   ├── IncomeEntryTile × N
    │   │   └── AddIncomeRow
    │   ├── TotalExpensesCard
    │   ├── SavingsCard
    │   └── SavingsGoalIndicator (conditional)
    ├── SliverToBoxAdapter — LabelFilterRow
    ├── SliverList — RecentExpensesList (max 15)
    └── SliverToBoxAdapter — SeeAllLink

FAB: FloatingActionButton (+ Add Expense, bottom right)
```

---

## State variations

### Loading
- Skeleton shimmer on all cards and list items
- FAB still visible and tappable
- MonthSelector disabled during first load

### Empty (no expenses, no income set)
- Income section shows: `EmptyState("Add expected income to estimate savings.", CTA: "Add Income")`
- Expense list section shows: `EmptyState("No expenses added yet.", CTA: "Add Expense")`
- Label filter row hidden when there are no expenses

### Empty (income set, no expenses)
- Income cards populated
- Savings shows `Estimated: 700,000 AMD` (expected income, zero expenses)
- Expense list shows empty state

### Populated (typical)
- All cards filled
- Last 10–15 expenses listed
- "See all →" link visible at the bottom of the list

### Filtered by label
- Label chip is highlighted
- Expense list shows only expenses with that label
- Summary cards (income, total expenses, savings) stay unfiltered — they always show totals
- "See all →" navigates to ExpenseListPage pre-filtered by that label

---

## Income section detail

```
Expected Income       700,000 AMD     [tappable row → MonthlyIncomePage]
Actual Income         720,000 AMD
  Salary              650,000 AMD     [−]
  Freelance            70,000 AMD     [−]
  + Add Income                        [tappable row → MonthlyIncomePage]
Total Expenses        510,000 AMD
Savings               210,000 AMD     (green tint — positive)
Savings Goal          300,000 AMD  ▓▓▓▓▓▓░░░░  70%
```

- Tapping Expected Income row or "Actual Income" header → `MonthlyIncomePage`
- Individual `[−]` buttons call `store.removeIncomeEntry(id)` — optimistic
- "+ Add Income" row → `MonthlyIncomePage`
- Savings card tint: green if savings > 0, red if < 0, grey if 0
- `SavingsGoalIndicator` hidden if no goal is set

---

## Label filter row

```
Horizontally scrollable, no scrollbar:
[All]  [● Food]  [● Transport]  [● Mortgage]  [● Entertainment]
```

- "All" is always first
- Chips ordered by descending total spend for the month
- Only labels that appear in at least one expense this month are shown
- Single select; active chip has filled background at label color 15% opacity
- Tapping active chip resets to "All"

---

## Recent expenses list

- Max 15 items, ordered newest first
- Each item is an `ExpenseCard`
- "See all →" link below the list (styled as `TextButton`)
- Swipe-to-delete on each item (with confirmation) — delegates to `DashboardStore.deleteExpense(id)`

---

## Key interactions

| Interaction | Result |
|---|---|
| Tap FAB | Push `AddExpenseRoute` |
| Tap Expected Income | Push `MonthlyIncomeRoute` |
| Tap income entry [−] | Optimistic remove via store |
| Tap "+ Add Income" | Push `MonthlyIncomeRoute` |
| Tap label chip | Filter expense list |
| Tap expense card | Push `ExpenseDetailRoute(id)` |
| Swipe expense | Delete with confirmation |
| Tap "See all →" | Push `ExpenseListRoute` (filtered if label active) |
| Tap settings icon | Push `SettingsRoute` |
| Swipe month selector | Change month |

---

## Store observables consumed

```dart
store.selectedMonth          // String "2026-06"
store.expectedIncome         // int?
store.actualIncome           // int (sum of entries)
store.incomeEntries          // ObservableList<IncomeEntry>
store.totalExpenses          // int
store.savings                // int (actual if entries exist, else estimated)
store.savingsIsEstimated     // bool
store.savingsGoal            // int?
store.savingsGoalProgress    // double? (0.0–1.0+)
store.savingsStatus          // SavingsStatus enum
store.labels                 // ObservableList<Label> (for filter row)
store.activeLabel            // Label?
store.recentExpenses         // ObservableList<Expense> (filtered, max 15)
store.isLoading              // bool
```
