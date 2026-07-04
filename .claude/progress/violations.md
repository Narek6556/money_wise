# Architecture Violations — Review Before Refactoring

Generated against rules updated 2026-07-03.
All items below must be fixed before new features are built on top of them.

---

## 1. Pages still using `useMemoized` + `Provider.value` (Rule: Store Injection)

**Rule:** Stores are created and disposed by `Provider(create:, dispose:)`. `useMemoized` and `Provider.value` are banned.

| File | Lines | Violation |
|---|---|---|
| `lib/features/expenses/presentation/pages/expense_list_page.dart` | 20, 47 | `useMemoized(() => getIt<ExpenseStore>())` + `Provider<ExpenseStore>.value(value: store, ...)` |
| `lib/features/expenses/presentation/pages/add_expense_page.dart` | 27, 45 | `useMemoized(() => getIt<ExpenseStore>())` + `Provider<ExpenseStore>.value(value: store, ...)` |

**Fix:**
```dart
// Replace useMemoized + Provider.value with:
return Provider<ExpenseStore>(
  create: (_) => getIt<ExpenseStore>(),
  dispose: (_, store) => store.dispose(),
  child: const _ExpenseView(),
);
```
Move `useEffect` navigation/error listeners into the private `_*View` widget.

---

## 2. Stores injecting Services (Rule: Use Case Layer)

**Rule:** Stores inject use cases only — never services, repositories, or DAOs.

| File | Injected (violating) |
|---|---|
| `lib/features/dashboard/presentation/store/dashboard_store.dart` | `ExpenseService`, `IncomeService` |
| `lib/features/expenses/presentation/store/expense_store.dart` | `ExpenseService`, `LabelService` |
| `lib/features/labels/presentation/store/label_store.dart` | `LabelService` |

**Fix:** Create use cases for each operation and inject those instead.

Example for `DashboardStore`:
```
domain/use_cases/get_expenses_use_case.dart     (→ ExpenseRepository)
domain/use_cases/get_income_use_case.dart       (→ IncomeRepository)
```
Then: `_DashboardStore(this._getExpenses, this._getIncome)`

---

## 3. Repositories returning domain entities (Rule: DTO/DAO Return Types)

**Rule:** Repositories return DTOs — not shared domain entities. Each screen maps DTOs to its own Freezed entity via `fromDto()`.

| File | Current return type | Should be |
|---|---|---|
| `lib/features/expenses/data/expense_repository.dart` | `Stream<List<Expense>>` | `Stream<List<ExpenseDto>>` |
| `lib/features/labels/data/label_repository.dart` | `Stream<List<Label>>` | `Stream<List<LabelDto>>` |

**Fix:**
1. Create `ExpenseDto` and `LabelDto` Freezed classes (mapped from `*Row`)
2. Update repositories to return `Stream<List<XDto>>`
3. Remove shared `Expense` / `Label` domain entities from `shared/domain/models/` (or keep if still used elsewhere — evaluate per model)
4. Each store/screen defines its own entity with a `fromDto()` factory mapping only the fields it needs

---

## Priority order

1. **Pages** (Rule 1) — isolated change, low risk, do these first
2. **Repositories → DTOs** (Rule 3) — must be done before creating use cases that type-check against DTOs
3. **Stores → Use Cases** (Rule 2) — depends on repositories returning DTOs first
