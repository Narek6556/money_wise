# Shared Widget Catalog

Widgets in `lib/shared/widgets/` are used across 2+ features. They are `HookWidget` (never `StatefulWidget`), accept typed params, and have zero store access. Widgets in `packages/design_system/` are pure `StatelessWidget`.

---

## SummaryCard

**Location:** `packages/design_system/lib/src/widgets/summary_card.dart`

Large financial summary card used for Expected Income, Total Expenses, and Savings.

```dart
SummaryCard(
  label: 'Total Expenses',
  amount: 510000,
  semanticColor: SummaryCardColor.neutral,  // .positive | .negative | .neutral
  subtitle: null,   // optional — e.g. 'Estimated'
)
```

- `amount` is always an integer (AMD)
- `semanticColor` maps to `AppColors.positive/negative/neutral` for a subtle background tint
- Displays `formatAmd(amount)` using `AppTextStyles.financialHero`

---

## LabelChip

**Location:** `packages/design_system/lib/src/widgets/label_chip.dart`

Tappable chip used in label filter rows and label pickers.

```dart
LabelChip(
  label: label,
  isSelected: activeLabel?.id == label.id,
  onTap: () => store.setActiveLabel(label),
)
```

- Color dot always shown left of name
- Selected state: filled background using label color at 20% opacity, colored border
- Unselected state: `AppColors.surfaceAlt` background

---

## ExpenseCard

**Location:** `lib/shared/widgets/expense_card.dart`

Single expense row used in Dashboard (recent list) and ExpenseList.

```dart
ExpenseCard(
  expense: expense,
  label: label,
  onTap: () => store.onExpenseTapped(expense.id),
)
```

Layout:
```
[4px label color bar]  Description              8,000 AMD
                       LabelName · Jun 28
```

- Left border uses `label.color`
- Amount is right-aligned, `AppTextStyles.bodyBold`
- Date/label row uses `AppTextStyles.caption` + `AppColors.textSecondary`

---

## IncomeEntryTile

**Location:** `lib/shared/widgets/income_entry_tile.dart`

A single actual income entry row with a remove button.

```dart
IncomeEntryTile(
  entry: entry,
  onRemove: () => store.removeEntry(entry.id),
)
```

- Description on the left, amount on the right
- Remove button is an `IconButton` with a trash or minus icon
- Used in both the Dashboard income section and MonthlyIncomePage

---

## SavingsGoalIndicator

**Location:** `lib/shared/widgets/savings_goal_indicator.dart`

Progress bar for savings vs goal. Hidden when no goal is set.

```dart
SavingsGoalIndicator(
  current: 210000,
  goal: 300000,
)
// or hidden:
SavingsGoalIndicator.hidden()
```

- Shows `70%` as text right of the bar
- Bar fills with `AppColors.positive` when progress < 100%, `AppColors.primary` when exceeded
- If `goal` is null or zero, renders `SizedBox.shrink()`

---

## LabelPickerSheet

**Location:** `lib/shared/widgets/label_picker_sheet.dart`

Bottom sheet for selecting or creating a label. Used in AddExpensePage and EditExpensePage.

```dart
showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  builder: (_) => LabelPickerSheet(
    labels: store.labels,
    onSelected: (label) => store.setLabel(label),
    onCreateRequested: (name) => store.createAndSelectLabel(name),
  ),
);
```

- Search bar at top filters the list in real time
- "Create 'X' label" row appears at the bottom when no label matches the search text
- Uses `BorderRadius.vertical(top: Radius.circular(20))` for the sheet shape

---

## MonthSelector

**Location:** `lib/shared/widgets/month_selector.dart`

Horizontal navigation control for selecting the active month.

```dart
MonthSelector(
  selectedMonth: store.selectedMonth,
  onPrevious: store.previousMonth,
  onNext: store.nextMonth,
)
```

- Displays month as "June 2026"
- Left/right chevron buttons
- Next button disabled when `selectedMonth` is the current month

---

## EmptyState

**Location:** `packages/design_system/lib/src/widgets/empty_state.dart`

Centered illustration + message + optional CTA button.

```dart
EmptyState(
  message: 'No expenses added yet.',
  actionLabel: 'Add Expense',
  onAction: () => context.router.push(AddExpenseRoute()),
)
```

---

## TopToast / showTopToast

**Location:** `lib/shared/widgets/top_toast.dart`

Global function that shows a temporary message banner at the top of the screen. Used by all pages to display store `errors$` messages.

```dart
showTopToast(context, 'Failed to delete expense. Please try again.');
```

- Uses `OverlayEntry`, dismisses after 3 seconds
- Always displayed above the status bar area
- Neutral dark background — not an error red (keeps tone calm)
