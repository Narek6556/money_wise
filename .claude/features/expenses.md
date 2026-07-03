# Feature: Expenses

The Expenses feature handles full CRUD for expense records. It is the most frequently used feature — adding expenses should take under 10 seconds.

---

## Screens

- `AddExpensePage` — minimal fast form for creating an expense
- `ExpenseListPage` — full list with search, filter, sort
- `ExpenseDetailPage` — edit or delete an existing expense

---

## Data Model

```json
{
  "id": "expense_id",
  "amount": 8000,
  "description": "Coffee and lunch",
  "labelId": "food_label_id",
  "date": "2026-06-28",
  "note": null,
  "createdAt": "2026-06-28T10:30:00",
  "updatedAt": "2026-06-28T10:30:00"
}
```

Fields:
- `amount` — integer (AMD, no decimals in MVP)
- `description` — short text
- `labelId` — foreign key to Label
- `date` — the date the expense occurred (not createdAt)
- `note` — optional free-text

---

## Add Expense Form

**UX requirements:**
- Amount field focused on open; numeric keyboard launches automatically
- Label field opens label picker (search + inline create)
- Date defaults to today; user can change
- Save button fixed at bottom
- After save → return to Dashboard

**Label picker behavior:**
- Shows existing labels
- Search by name
- If typed name has no match → show "Create 'X' label" option
- Selecting "Create" creates the label and attaches it to the expense

---

## Expense List

**Capabilities:**
- Search by description (real-time, client-side)
- Filter by label (single selection)
- Filter by date range
- Sort: Newest / Oldest / Highest amount

**Expense card layout:**
```
[Label Color]  Coffee and lunch     8,000 AMD
               Food · June 28
```

**Actions per item:**
- Tap → open `ExpenseDetailPage` (edit)
- Swipe or long-press → delete with confirmation

---

## Business Logic

```
Total Expenses (month) = sum of Expense.amount where date falls in selected month
```

Month is derived from the `date` field, not `createdAt`.

---

## Architecture

**Layer:** `features/expenses/`

```
expenses/
├── data/
│   └── expense_repository.dart    # ExpenseRow → Expense domain model
├── domain/
│   └── expense_service.dart       # BehaviorSubject<List<Expense>>, CRUD ops
└── presentation/
    ├── pages/
    │   ├── add_expense_page.dart
    │   ├── expense_list_page.dart
    │   └── expense_detail_page.dart
    ├── store/
    │   └── expense_store.dart
    └── widgets/
        ├── expense_card.dart
        └── label_picker_sheet.dart
```

**EventBus events emitted:**
- `ExpenseAdded(Expense expense)`
- `ExpenseUpdated(Expense expense)`
- `ExpenseDeleted(int id)`

These events are consumed by `DashboardService` and `AnalyticsService` to keep their streams current.

---

## Optimistic Updates

All mutations (add, edit, delete) follow the optimistic update pattern:

1. Snapshot current `_expenses` list
2. Apply change immediately to observable
3. Persist via `ExpenseService`
4. On failure: rollback to snapshot + emit error message via `_errors` PublishSubject
5. Page listens to `errors$` and shows a top toast

---

## Empty States

| Condition | Message | CTA |
|---|---|---|
| No expenses for month | "No expenses added yet. Start by adding your first expense." | Add Expense |
| No results for search/filter | "No expenses match your search." | Clear filters |
