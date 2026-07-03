# Screen: Expenses (Full List)

## Purpose

Full expense list for the selected month with search, filter, and sort. The "See all" destination from Dashboard.

---

## Screens in this feature

- `ExpenseListPage` — list with controls
- `AddExpensePage` — create new expense
- `ExpenseDetailPage` — edit or delete an existing expense

---

## ExpenseListPage layout

```
SafeArea
└── Column
    ├── AppBar (title = month name, e.g. "June 2026", back arrow)
    │   └── actions: [SearchIcon, SortIcon]
    ├── MonthSelector (same component as Dashboard)
    ├── LabelFilterRow (horizontally scrollable chips)
    ├── SearchBar (collapsible — shown when SearchIcon tapped)
    └── Expanded → ListView of ExpenseCard items

FAB: FloatingActionButton (+ Add Expense)
```

---

## State variations

### Loading
- Shimmer skeleton for 6–8 expense card rows

### Empty (no expenses this month)
```
EmptyState(
  message: 'No expenses added yet.',
  actionLabel: 'Add Expense',
  onAction: () => context.router.push(AddExpenseRoute()),
)
```

### Empty (filters active, no results)
```
EmptyState(
  message: 'No expenses match your search.',
  actionLabel: 'Clear filters',
  onAction: store.clearFilters,
)
```

### Populated
- Full list, newest first by default
- Swipe right to delete (with `showDialog` confirmation)
- Tap row to open `ExpenseDetailPage`

---

## Controls

### Search
- Full-width text field slides down when search icon tapped
- Filters list in real time (client-side, no debounce needed for local data)
- Matches against `expense.description` (case-insensitive, trimmed)
- Clear button (×) resets to unfiltered

### Label filter
- Same `LabelFilterRow` as Dashboard
- "All" resets label filter
- Combines with search — both filters active simultaneously

### Sort
- `BottomSheet` with 3 options:
  - Newest first (default)
  - Oldest first
  - Highest amount
- Selected option shown with a checkmark

---

## AddExpensePage layout

```
Scaffold
├── AppBar (title = "Add Expense", leading = CloseButton X)
└── Column
    ├── Expanded → SingleChildScrollView
    │   └── Column (padding: AppSpacing.pagePadding)
    │       ├── AmountField (autofocus, large text, numeric keyboard)
    │       ├── DescriptionField
    │       ├── LabelField (opens LabelPickerSheet on tap)
    │       └── DateField (opens date picker on tap, defaults to today)
    └── SaveButton (fixed at bottom, full width, disabled until amount > 0)
```

Amount field UX:
- Font: `AppTextStyles.financialHero`, centered
- Placeholder: `0 AMD`, dimmed
- Input: digits only — show `8,000 AMD` formatted as user types
- Backspace clears digit by digit

---

## ExpenseDetailPage layout

Same form as AddExpensePage, pre-filled. Additional elements:

- AppBar title: "Edit Expense"
- Leading: back chevron (not close X — data already saved)
- Bottom row: `[Delete]` (destructive, left) `[Save Changes]` (right)
- Delete shows confirmation: "Delete this expense?" with Cancel / Delete buttons

---

## Dirty state handling

Both form pages track `isDirty` in their store:

```dart
@computed
bool get isDirty =>
    amount != _initialAmount ||
    description != _initialDescription ||
    labelId != _initialLabelId ||
    date != _initialDate;
```

If `isDirty` and user tries to close → show "Discard changes?" confirmation.

---

## Key interactions

| Interaction | Result |
|---|---|
| Tap FAB | Push `AddExpenseRoute` |
| Tap search icon | Expand search bar |
| Tap sort icon | Show sort bottom sheet |
| Tap label chip | Filter list by label |
| Tap expense row | Push `ExpenseDetailRoute(id)` |
| Swipe expense right | Confirm → delete (optimistic) |
| Close on AddExpensePage | Discard dialog if dirty |
| Save on AddExpensePage | `store.save()` → pop → Dashboard updates via EventBus |

---

## Store observables consumed (ExpenseListStore)

```dart
store.selectedMonth         // String
store.searchQuery           // String
store.activeLabel           // Label?
store.sortOrder             // SortOrder enum
store.filteredExpenses      // ObservableList<Expense> — computed
store.labels                // ObservableList<Label> — for filter row
store.isLoading             // bool
```

## Store observables consumed (AddExpenseStore / EditExpenseStore)

```dart
store.amount                // int
store.description           // String
store.selectedLabel         // Label?
store.date                  // DateTime
store.isDirty               // bool (computed)
store.isSaving              // bool
store.availableLabels       // ObservableList<Label>
```
