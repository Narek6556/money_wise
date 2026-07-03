# All Screens

Source: `.claude/ui/previews/home.html` (Home prototype) + `.claude/ui/previews/index.html` (wireframe board) + design brief `mqy888qa-ui_design_brief.md`.

For each screen: route, purpose, key components, primary action, store.

---

## 1. Onboarding — Step 1: Currency

| | |
|---|---|
| **Route** | `OnboardingCurrencyRoute` (initial, guarded) |
| **Purpose** | First-launch prompt: pick currency (AMD default). |
| **Key components** | Full-screen card, currency option list (AMD pre-selected), `Continue` button fixed at bottom |
| **Primary action** | Tap Continue → navigate to Step 2 |
| **Store** | `OnboardingStore` — holds `selectedCurrency`, `saveCurrencyAndAdvance()` |
| **Notes** | No illustrations; minimal card. Guarded by `OnboardingGuard` — skipped if `prefs.onboardingComplete`. |

---

## 2. Onboarding — Step 2: Expected Income

| | |
|---|---|
| **Route** | `OnboardingIncomeRoute` |
| **Purpose** | First-launch prompt: enter expected income for current month. |
| **Key components** | Large amount input field (numeric keyboard, auto-focus), month label (read-only), `Continue` button |
| **Primary action** | Enter amount → Continue → saves `MonthlyIncome.expectedIncome` → navigate to Home |
| **Store** | `OnboardingStore` — holds `enteredAmount`, `saveIncomeAndComplete()` |
| **Notes** | Amount style uses `AppTextStyles.amountHero`. Can be skipped (amount = 0). |

---

## 3. Home (Dashboard)

| | |
|---|---|
| **Route** | `HomeRoute` (Shell tab 0) |
| **Purpose** | Monthly financial summary + recent expense list. Primary screen. |
| **Key components** | `MonthSelector`, `MiniSummaryCard` ×2, `IncomeCard`, `SavingsCard`, `GoalProgressBar`, `SectionHeader`, `LabelFilterChips`, `ExpenseListItem` list, `AppFAB`, `AppBottomNav` |
| **Primary action** | FAB → `AddExpenseRoute` |
| **Store** | `HomeStore` |
| **Notes** | Full spec in `.claude/ui/screens/home.md`. All animations specified there. |

---

## 4. Add Expense

| | |
|---|---|
| **Route** | `AddExpenseRoute` (pushed over shell) |
| **Purpose** | Fast form to create a new expense. Target: under 10 seconds to complete. |
| **Key components** | AppBar (title "Add Expense", leading `CloseButton`), large `AmountField` (auto-focus, numeric), `DescriptionField`, `LabelField` (opens picker), `DateField` (defaults today), `SaveButton` fixed bottom |
| **Primary action** | Tap Save → `store.save()` → pop → Home updates |
| **Store** | `AddExpenseStore` — `amount`, `description`, `selectedLabel`, `date`, `isDirty` (computed), `isSaving`, `availableLabels`, `save()` |
| **Notes** | Amount field: `AppTextStyles.amountHero`, centered, numeric keyboard. Close button shows discard dialog if `isDirty`. |

---

## 5. Label Picker — Bottom Sheet

| | |
|---|---|
| **Route** | Modal bottom sheet (no route) — shown via `showModalBottomSheet` |
| **Purpose** | Select an existing label or create a new one inline while adding/editing an expense. |
| **Key components** | Handle bar, search `TextField`, `ListView` of label rows (color dot + name + icon), "Create 'X' label" row at bottom (shown when search has no match) |
| **Primary action** | Tap label → sheet pops, label returned to caller |
| **Store** | `LabelPickerStore` — `searchQuery`, `filteredLabels` (computed), `onSelected(Label)`, `onCreateRequested(String name)` |
| **Notes** | Sheet uses `AppRadius.sheetBr`. `isScrollControlled: true`. "Create" row shown only when `searchQuery.isNotEmpty && filteredLabels.isEmpty`. |

---

## 6. Create Label

| | |
|---|---|
| **Route** | `CreateLabelRoute` (pushed over label picker or expense form) |
| **Purpose** | Create a new label with name, color, and optional icon. |
| **Key components** | AppBar ("Create label"), `LabelNameField`, color swatch grid (~10 swatches from `AppColors.labelPalette`), optional icon grid, `SaveButton` |
| **Primary action** | Tap Save → create label → pop with new `Label` → expense form sets it |
| **Store** | `LabelFormStore` — `name`, `selectedColor`, `selectedIcon`, `isSaving`, `save()` returns `Label` |
| **Notes** | Also used for Edit Label (prefilled). Route param `labelId: int?` — null = create, non-null = edit. |

---

## 7. Expense List

| | |
|---|---|
| **Route** | `ExpenseListRoute` (Shell tab 1) |
| **Purpose** | Full monthly expense list with search, filter, and sort. "See all" destination from Home. |
| **Key components** | `MonthSelector`, search `TextField` (collapsible), `LabelFilterChips`, sort bottom sheet trigger, `ListView` of `ExpenseListItem`, `AppFAB` |
| **Primary action** | Tap expense row → `ExpenseDetailRoute(id)` |
| **Store** | `ExpenseListStore` — `selectedMonth`, `searchQuery`, `activeFilter`, `sortOrder`, `filteredExpenses` (computed), `clearFilters()` |
| **Notes** | Swipe-to-delete per row with confirm dialog. Full spec in `.claude/ui/screens/expenses.md`. |

---

## 8. Expense Detail / Edit

| | |
|---|---|
| **Route** | `ExpenseDetailRoute(id: int)` |
| **Purpose** | Edit an existing expense or delete it. Same form layout as Add Expense, pre-filled. |
| **Key components** | AppBar ("Edit Expense", back chevron), pre-filled form fields (Amount, Description, Label, Date), `SaveChangesButton` right-bottom, `DeleteButton` left-bottom |
| **Primary action** | Save changes → optimistic update → pop |
| **Store** | `EditExpenseStore(id)` — same shape as `AddExpenseStore`, loads initial values, tracks `isDirty` |
| **Notes** | Delete shows `showDialog` confirmation: "Delete this expense?" → Cancel / Delete. Deletion is optimistic with rollback. |

---

## 9. Analytics

| | |
|---|---|
| **Route** | `AnalyticsRoute` (Shell tab 2) |
| **Purpose** | Monthly spending breakdown by label + savings rate. Read-only. |
| **Key components** | `MonthSelector`, `MonthlySummaryRow` (4 stat chips), `LabelBreakdownChart` (horizontal bars or donut via `CustomPainter`), ranked `LabelBreakdownList`, `InsightText` |
| **Primary action** | Tap label row → `ExpenseListRoute(labelId, month)` |
| **Store** | `AnalyticsStore` — `selectedMonth`, `summary` (`AnalyticsSummary?`), `breakdown` (`ObservableList<LabelBreakdown>`), `insightText` (computed), `isLoading` |
| **Notes** | No own data layer — consumes `AnalyticsService` which combines `ExpenseService` + `IncomeService`. Full spec in `.claude/ui/screens/analytics.md`. |

---

## 10. Monthly Income Edit

| | |
|---|---|
| **Route** | `MonthlyIncomeRoute` (pushed over shell — accessible from Home income area) |
| **Purpose** | Edit expected income, savings goal, and actual income entries for a month. |
| **Key components** | AppBar ("June 2026" month title), `ExpectedIncomeField`, `SavingsGoalField` (optional), total "Actual Income" display, `IncomeEntryRow` list (add/remove), `AddIncomeRow`, "Difference" line |
| **Primary action** | Add income entry → `store.addEntry(amount, description)` |
| **Store** | `MonthlyIncomeStore` — `expectedIncome`, `savingsGoal`, `entries`, `actualTotal` (computed), `difference` (computed), `setExpectedIncome()`, `setSavingsGoal()`, `addEntry()`, `removeEntry()` — all optimistic |
| **Notes** | Difference line: "+X AMD above expected" (green) / "−X AMD below expected" (red) / neutral. All mutations optimistic with rollback. |

---

## 11. Labels Management

| | |
|---|---|
| **Route** | `LabelsRoute` (accessible from Settings, not from bottom nav) |
| **Purpose** | View and manage all global labels — create, edit, delete. |
| **Key components** | AppBar ("Labels"), list of label rows (color dot + name + this-month total), `CreateLabelButton`, edit/delete per row |
| **Primary action** | Tap row → `CreateLabelRoute(labelId: id)` (edit) |
| **Store** | `LabelListStore` — `labels`, `deleteLabel(id)` (with confirmation + optional reassign to Other) |
| **Notes** | Delete confirmation: "Move expenses to 'Other' and delete" / Cancel. If label has no expenses, delete immediately. |

---

## 12. Settings

| | |
|---|---|
| **Route** | `SettingsRoute` (accessible from Home/Expenses AppBar icon) |
| **Purpose** | App-wide configuration: labels link, currency, default savings goal. |
| **Key components** | Settings list rows: "Labels →", "Currency", "Default Savings Goal" |
| **Primary action** | Tap "Labels →" → `LabelsRoute` |
| **Store** | `SettingsStore` — wraps `UserPreferencesService` |
| **Notes** | No own data layer. Dark mode toggle is backlog — scaffold the row but mark it as "coming soon". |

---

## 13. Empty States

Empty states are inline components, not separate screens. They appear within the host screen when data is absent.

| Context | Widget | Message | CTA |
|---|---|---|---|
| Home — no expenses | `EmptyState` inside expense list area | "No expenses added yet." | "Add Expense" → `AddExpenseRoute` |
| Home — filter active, 0 results | Inline text below chips | "No expenses for this label yet." | — |
| Home — no income | Inline in `IncomeCard` | "Add expected income to estimate savings." | "Add Income" → `MonthlyIncomeRoute` |
| Expense List — empty month | `EmptyState` full area | "No expenses this month." | "Add Expense" |
| Expense List — search/filter no results | `EmptyState` | "No expenses match your search." | "Clear filters" |
| Labels — no labels | `EmptyState` | "No labels yet. Create one while adding an expense." | — |
| Analytics — no data | `EmptyState` | "No data for this month yet." | "Add Expense" |

`EmptyState` widget signature:
```dart
EmptyState({
  required String message,
  String? actionLabel,
  VoidCallback? onAction,
})
```
