# Feature: Income

The Income feature manages the user's monthly income: a single expected income value plus an unbounded list of actual income entries. It also owns the optional savings goal.

---

## Screens

- `MonthlyIncomePage` — accessible by tapping the income area on the Dashboard

---

## Data Models

### MonthlyIncome
One record per month. Holds expected income and the optional savings goal.

```json
{
  "id": "monthly_income_id",
  "month": "2026-06",
  "expectedIncome": 700000,
  "currency": "AMD",
  "savingsGoal": 300000,
  "createdAt": "2026-06-01T09:00:00",
  "updatedAt": "2026-06-28T10:30:00"
}
```

### IncomeEntry
Multiple entries per `MonthlyIncome`. Each entry is a single source of actual income.

```json
{
  "id": "income_entry_id",
  "monthlyIncomeId": "monthly_income_id",
  "amount": 650000,
  "description": "Salary",
  "createdAt": "2026-06-01T09:00:00"
}
```

---

## Monthly Income Screen

```
Month: June 2026

Expected Income     700,000 AMD

Actual Income       720,000 AMD
  Salary            650,000 AMD  [remove]
  Freelance          70,000 AMD  [remove]
  + Add Income entry

Savings Goal        300,000 AMD

Difference          +20,000 AMD above expected
```

**Fields:**
- Expected income — single editable value
- Savings goal — optional, editable
- Actual income entries — list; add new at any time, remove any existing
- Difference line — computed, read-only

---

## Business Logic

```
Actual Income = sum of all IncomeEntry.amount for the month
Difference    = Actual Income − Expected Income
```

Difference display:
- Positive → "+X AMD above expected"
- Negative → "−X AMD below expected"
- Zero → "Exactly as expected"

Savings calculation (owned by DashboardService / AnalyticsService, not here):
```
If IncomeEntry records exist:
  Actual Savings = Actual Income − Total Expenses
Else:
  Estimated Savings = Expected Income − Total Expenses
```

---

## Architecture

**Layer:** `features/income/`

```
income/
├── data/
│   └── income_repository.dart     # IncomeRow / IncomeEntryRow → domain models
├── domain/
│   └── income_service.dart        # BehaviorSubject<MonthlyIncome>, entry CRUD
└── presentation/
    ├── pages/
    │   └── monthly_income_page.dart
    ├── store/
    │   └── income_store.dart
    └── widgets/
        └── income_entry_tile.dart
```

**`IncomeService` exposes:**
- `income$(String month)` → `Stream<MonthlyIncome?>` — replays via BehaviorSubject
- `setExpectedIncome(String month, int amount)`
- `setSavingsGoal(String month, int? goal)`
- `addEntry(String month, int amount, String? description)`
- `removeEntry(String entryId)`

---

## Onboarding Flow

On first app open:
1. App prompts for currency preference
2. App prompts for expected income for the current month
3. `MonthlyIncome` record is created; user lands on empty Dashboard

---

## Empty States

| Condition | Message | CTA |
|---|---|---|
| No expected income set | "Add expected income to estimate your monthly savings." | Add Income |
