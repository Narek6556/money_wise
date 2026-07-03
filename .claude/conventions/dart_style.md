# Dart Style & Conventions

## File naming

- `snake_case` for all files: `expense_list_store.dart`, `monthly_income_page.dart`
- One public class per file (private helpers allowed in same file)
- File name mirrors the primary class name: `ExpenseListStore` → `expense_list_store.dart`

### Suffixes

| Suffix | Meaning |
|---|---|
| `_page.dart` | `@RoutePage()` HookWidget — a navigable screen |
| `_store.dart` | MobX store (`@injectable`) |
| `_service.dart` | Domain service (`@singleton`) |
| `_repository.dart` | Data repository (`@lazySingleton`) |
| `_dao.dart` | Drift DAO (`@DriftAccessor`) |
| `_row.dart` | Freezed model wrapping a Drift table row |
| `_table.dart` | Drift table definition |
| `_widget.dart` | Reusable HookWidget or StatelessWidget |
| `_sheet.dart` | Content class for a bottom sheet |
| `app_module.dart` | `@module` DI registration file |

---

## Class naming

| Type | Convention | Example |
|---|---|---|
| Page | `PascalCase` + `Page` | `ExpenseListPage` |
| Store | `PascalCase` + `Store` | `ExpenseListStore` |
| Service | `PascalCase` + `Service` | `ExpenseService` |
| Repository | `PascalCase` + `Repository` | `ExpenseRepository` |
| DAO | `PascalCase` + `Dao` | `ExpensesDao` |
| Table | `PascalCase` + `Table` | `ExpensesTable` |
| Row model | `PascalCase` + `Row` | `ExpenseRow` |
| Domain entity | `PascalCase`, no suffix | `Expense`, `Label`, `IncomeEntry` |
| Freezed event | `PascalCase`, no suffix | `AppEvent`, `NavEvent` |
| Constants | `PascalCase` abstract final class | `AppColors`, `AppSpacing` |
| Enum | `PascalCase` enum, values `camelCase` | `SortOrder.newest` |

---

## Widget rules

```dart
// ✅ CORRECT — page widget
@RoutePage()
class ExpenseListPage extends HookWidget { ... }

// ✅ CORRECT — shared reusable widget
class ExpenseCard extends HookWidget { ... }

// ✅ CORRECT — design system primitive
class SummaryCard extends StatelessWidget { ... }  // in packages/design_system/ only

// ❌ FORBIDDEN — StatefulWidget anywhere in lib/
class SomePage extends StatefulWidget { ... }

// ❌ FORBIDDEN — StatelessWidget in lib/
class SomePage extends StatelessWidget { ... }
```

Private widgets within a page file are prefixed with `_`:

```dart
// In expense_list_page.dart
class _ExpenseListView extends HookWidget { ... }
class _EmptyExpenseState extends HookWidget { ... }
```

---

## MobX annotations

```dart
// ✅ Use @readonly for observable fields exposed to widgets — prevents external mutation
@readonly
ObservableList<Expense> _expenses = ObservableList();

// ❌ Not @observable for lists — widgets can mutate it directly
@observable
ObservableList<Expense> expenses = ObservableList();

// ✅ @computed for derived values
@computed
List<Expense> get filteredExpenses => _expenses
    .where((e) => activeLabel == null || e.labelId == activeLabel!.id)
    .toList();

// ✅ @action for all state mutations
@action
void _onExpenses(List<Expense> list) {
  _expenses = ObservableList.of(list);
}
```

The `part` directive is required in every store file:
```dart
part 'expense_list_store.g.dart';
```

---

## Freezed models

```dart
// Domain entity (lib/shared/domain/models/)
@freezed
class Expense with _$Expense {
  const factory Expense({
    required int id,
    required int amount,
    required String description,
    required int labelId,
    required DateTime date,
    String? note,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Expense;
}
```

```dart
// Sealed event hierarchy
@freezed
sealed class NavEvent with _$NavEvent {
  const factory NavEvent.pop() = NavPop;
  const factory NavEvent.openDetail(int id) = NavOpenDetail;
}
```

Always use `sealed` for event/state hierarchies that are switched on. Use regular `@freezed` for data models.

---

## Injectable annotations

```dart
// @singleton — one instance, created eagerly
@singleton
class ExpenseService { ... }

// @lazySingleton — one instance, created on first use
@lazySingleton
class ExpenseRepository { ... }

// @injectable — new instance each time getIt<T>() is called
@injectable
class ExpenseListStore { ... }

// @module — for external/async registrations
@module
abstract class AppModule {
  @singleton
  AppDatabase get database => AppDatabase();
}
```

---

## Import ordering

Dart's `dart fix` and `lints` enforce this. Apply this order manually if the linter doesn't:

```dart
// 1. Dart SDK
import 'dart:async';

// 2. Flutter
import 'package:flutter/material.dart';

// 3. External packages (alphabetical)
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx/mobx.dart';

// 4. Internal packages (design_system, database)
import 'package:money_wise_database/money_wise_database.dart';

// 5. App-relative imports (lib/)
import '../../../shared/domain/models/expense.dart';
import '../store/expense_list_store.dart';

// 6. Part directives
part 'expense_list_store.g.dart';
```

---

## Forbidden patterns

```dart
// ❌ Never use Navigator directly
Navigator.of(context).push(...);

// ❌ Never use raw SharedPreferences outside UserPreferencesService
final prefs = await SharedPreferences.getInstance();

// ❌ Never import drift in lib/
import 'package:drift/drift.dart';

// ❌ Never use *Row models in stores or services
void _onRows(List<ExpenseRow> rows) { ... }  // repositories only

// ❌ Never call getIt inside a private widget
class _SomeWidget extends HookWidget {
  Widget build(BuildContext context) {
    final store = getIt<ExpenseListStore>();  // WRONG
  }
}

// ❌ Never put BehaviorSubject in a store
class _MyStore with Store {
  final BehaviorSubject<List<Expense>> _expenses = BehaviorSubject();  // WRONG
}

// ❌ Never add a widget to shared/widgets/ used by only one feature
// It belongs in feature/presentation/widgets/ until a second feature needs it
```

---

## analysis_options.yaml

```yaml
include: package:flutter_lints/flutter.yaml

linter:
  rules:
    - always_use_package_imports
    - avoid_print
    - prefer_const_constructors
    - prefer_final_fields
    - require_trailing_commas
    - sort_pub_dependencies
```
