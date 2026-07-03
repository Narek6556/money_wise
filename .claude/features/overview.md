# MoneyWise — Feature Overview

MoneyWise is an offline-first personal finance Flutter app (AMD currency) focused on monthly expense tracking, income management, and savings visibility. There is no backend — all data is stored locally via Drift.

---

## Core Mental Model

The app is organized around **months**. Every entity (expense, income entry, savings goal) belongs to a month. The user's primary workflow is: add expenses → track income → understand savings.

---

## Navigation (Bottom Tab Bar)

| Tab | Screen |
|---|---|
| Home | Dashboard — monthly summary + last 10–15 expenses |
| Expenses | Full expense list with search, filter, sort |
| Analytics | Spending breakdown by label + savings rate |

Labels and Settings are accessible inline (during expense creation) and via a Settings entry point — not a dedicated nav tab in MVP.

---

## Features at a Glance

### Dashboard
The main screen. Aggregates data from Expenses, Income, and Labels into a monthly summary.

- Month selector
- Expected income card
- Actual income section (list of entries, add/remove inline)
- Total expenses
- Savings (estimated or actual depending on whether actual income exists)
- Savings goal progress bar (if goal is set)
- Label filter chips — filters the expense list below
- Last 10–15 expenses for the selected month
- "See all" → navigates to Expenses screen
- Floating "+ Add Expense" button

**Service:** `DashboardService` — combines expense, income, and label streams via `Rx.combineLatest`.

---

### Expenses
Full CRUD for expense records. Each expense belongs to a month via its date.

- Fields: amount, description, label, date, optional note
- Add expense form: amount focused on open, numeric keyboard, label picker with inline create
- Expense list: search by description, filter by label/date, sort (newest/oldest/highest)
- Edit and delete per item
- Optimistic updates with rollback on failure
- Emits `ExpenseAdded`, `ExpenseUpdated`, `ExpenseDeleted` events on EventBus

**Service:** `ExpenseService` | **Repository:** `ExpenseRepository` | **DAO:** expense DAO in `packages/database/`

---

### Income
Manages monthly income: one expected income value + multiple actual income entries per month.

- Expected income: single AMD value set at month start
- Actual income: multiple entries (amount + description e.g. "Salary", "Freelance")
- Actual income total = sum of all entries for the month
- Optional savings goal per month (or as a default)
- Shows difference: expected vs actual income

**Service:** `IncomeService` | **Repository:** `IncomeRepository`

**Data models:** `MonthlyIncome` (expected income, savings goal) + `IncomeEntry` (amount, description, monthlyIncomeId)

---

### Labels
Global label management. Labels are the primary organizing unit for expenses.

- Fields: name, color, optional icon
- Default labels seeded on first run: Food, Transport, Rent, Mortgage, Entertainment, Health, Subscriptions, Shopping, Gifts, Education, Other
- Created inline during expense entry (if typed name doesn't exist → "Create 'X' label")
- Managed via Settings screen (create, edit, delete)
- Deleting a label with expenses requires confirmation (move to "Other" or cancel)
- No dedicated nav tab in MVP

**Service:** `LabelService` | **Repository:** `LabelRepository`

---

### Analytics
Read-only aggregation of expense and income data. No own data layer — derives everything from `ExpenseService` and `IncomeService`.

Monthly summary:
- Total income, expenses, savings, savings rate (`savings / actual income × 100`)

Spending by label:
- Per-label total + percentage of monthly expenses
- Bar or donut chart + ranked list
- Tapping a label navigates to filtered expense list

Insight copy:
- "Your biggest expense this month was Mortgage."
- "You saved 29% of your actual income."

**Service:** `AnalyticsService` — combines expense + income streams, computes label breakdowns

---

### Settings
Entry point for app-wide configuration. No own data layer — wraps `UserPreferencesService`.

- Label management (redirects to Labels CRUD)
- Currency preference
- Savings goal default
- Dark/light mode toggle (backlog)

**Service:** `SettingsService`

---

## Business Logic Summary

```
Actual Income     = sum of IncomeEntry.amount for the month
Total Expenses    = sum of Expense.amount for the month
Estimated Savings = ExpectedIncome − Total Expenses   (no actual entries yet)
Actual Savings    = Actual Income − Total Expenses    (when entries exist)
Savings Rate      = Actual Savings / Actual Income × 100
Savings Goal %    = Actual Savings / SavingsGoal × 100
Label Total       = sum of Expense.amount where labelId matches, in month
Label Percentage  = Label Total / Total Expenses × 100
```

---

## Data Models (Domain Layer)

| Model | Key Fields |
|---|---|
| `Expense` | id, amount, description, labelId, date, createdAt, updatedAt |
| `Label` | id, name, color, icon, createdAt |
| `MonthlyIncome` | id, month (YYYY-MM), expectedIncome, savingsGoal, currency |
| `IncomeEntry` | id, monthlyIncomeId, amount, description, createdAt |

---

## MVP Scope

**In scope:** add/edit/delete expenses, label CRUD, expected + actual income, savings calculation, label-based analytics, month selector, local storage.

**Out of scope:** budget per label, recurring expenses, export, cloud sync, multiple accounts, receipt scanning, AI insights, push notifications.

---

## Backlog (Post-MVP)

- Monthly budget limit per label with over-budget warnings
- Dark/light mode (system-aware + manual override)
- AI chat for natural-language spending queries
- Recurring expenses
- CSV/PDF export
- Cloud sync (iCloud / Google Drive)
- Yearly overview screen
- Label budget rollover
