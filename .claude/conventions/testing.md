# Testing Conventions

## What must be tested

| Layer | Test target | Priority |
|---|---|---|
| MobX Stores | All `@action` methods, `@computed` values, optimistic rollback | High |
| Services | Business logic calculations (savings, label %, savings rate) | High |
| Repositories | *Row → Entity mapping, no business logic | Medium |
| DAOs | SQL query correctness (use in-memory Drift DB) | Medium |
| Widgets | Key interactions and empty states | Low (manual verify first) |

Services contain the business logic (savings calculations, label percentages). Test them thoroughly.

---

## File locations

Mirror the source structure under `test/`:

```
test/
├── features/
│   ├── expenses/
│   │   ├── expense_service_test.dart
│   │   ├── expense_repository_test.dart
│   │   └── expense_list_store_test.dart
│   ├── income/
│   │   ├── income_service_test.dart
│   │   └── income_store_test.dart
│   ├── dashboard/
│   │   └── dashboard_store_test.dart
│   └── analytics/
│       └── analytics_service_test.dart
├── shared/
│   └── services/
│       └── event_bus_test.dart
└── packages/
    └── database/
        └── daos/
            ├── expenses_dao_test.dart
            └── labels_dao_test.dart
```

Test files in `test/packages/database/` run from the main app — do not put them inside `packages/database/` unless you add a separate test runner there.

---

## Mocking with Mockito

```bash
# pubspec.yaml dev_dependencies
mockito: ^5.x
build_runner: ^2.x
```

Annotate test files to generate mocks:

```dart
// test/features/expenses/expense_list_store_test.dart

@GenerateMocks([ExpenseService])
void main() { ... }
```

Run once after adding `@GenerateMocks`:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Generated file: `expense_list_store_test.mocks.dart` — committed, not gitignored.

---

## Store test pattern

```dart
@GenerateMocks([ExpenseService])
void main() {
  late MockExpenseService mockService;
  late ExpenseListStore store;
  late StreamController<List<Expense>> expensesController;

  setUp(() {
    mockService = MockExpenseService();
    expensesController = StreamController<List<Expense>>.broadcast();
    when(mockService.expenses$).thenAnswer((_) => expensesController.stream);
    store = ExpenseListStore(mockService);
  });

  tearDown(() {
    store.dispose();
    expensesController.close();
  });

  test('initializes with empty list', () {
    expect(store.expenses, isEmpty);
  });

  test('populates from service stream', () async {
    final expenses = [fakeExpense(id: 1), fakeExpense(id: 2)];
    expensesController.add(expenses);
    await Future.microtask(() {});  // let MobX propagate
    expect(store.expenses.length, 2);
  });

  test('deleteExpense: optimistic removal, rollback on failure', () async {
    final expenses = [fakeExpense(id: 1), fakeExpense(id: 2)];
    expensesController.add(expenses);
    await Future.microtask(() {});

    when(mockService.delete(1)).thenThrow(Exception('DB error'));

    String? errorMessage;
    store.errors$.listen((msg) => errorMessage = msg);

    await store.deleteExpense(1);

    expect(store.expenses.length, 2);           // rolled back
    expect(errorMessage, isNotNull);             // error emitted
    expect(store.expenses.any((e) => e.id == 1), isTrue);
  });
}
```

---

## Service test pattern (business logic focus)

```dart
@GenerateMocks([ExpenseRepository, IncomeRepository, EventBus])
void main() {
  group('DashboardService savings calculation', () {
    test('uses actual income when entries exist', () {
      // setup streams with known data
      // verify savings = actualIncome - totalExpenses
    });

    test('falls back to expected income when no entries', () {
      // setup MonthlyIncome with no IncomeEntry records
      // verify savings = expectedIncome - totalExpenses
    });

    test('savings rate = savings / actualIncome * 100', () {
      // verify to 1 decimal place
    });

    test('label percentage = labelTotal / totalExpenses * 100', () {
      // use 2 labels with known amounts
    });
  });
}
```

---

## DAO test pattern (in-memory Drift)

```dart
void main() {
  late AppDatabase db;
  late ExpensesDao dao;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    dao = db.expensesDao;
  });

  tearDown(() => db.close());

  test('watchByMonth returns only expenses in that month', () async {
    // insert expenses in June and July
    // watch June — expect only June expenses
    final stream = dao.watchByMonth(DateTime(2026, 6));
    final first = await stream.first;
    expect(first.length, juneCount);
  });
}
```

```dart
// packages/database/lib/src/app_database.dart
// Add a testing constructor:
AppDatabase.forTesting(QueryExecutor e) : super(e);
```

---

## Test helpers

```dart
// test/helpers/fake_data.dart

Expense fakeExpense({
  int id = 1,
  int amount = 10000,
  String description = 'Test expense',
  int labelId = 1,
  DateTime? date,
}) => Expense(
  id: id,
  amount: amount,
  description: description,
  labelId: labelId,
  date: date ?? DateTime(2026, 6, 15),
  createdAt: DateTime(2026, 6, 15),
  updatedAt: DateTime(2026, 6, 15),
);

Label fakeLabel({int id = 1, String name = 'Food', String color = '#FF9500'}) =>
    Label(id: id, name: name, color: color, createdAt: DateTime(2026, 6, 1));
```

---

## What not to test

- Widget rendering / visual layout (use golden tests if needed, but not in MVP)
- Dart SDK or third-party library behavior
- Auto-generated code (`*.g.dart`, `*.freezed.dart`)
- Trivial getters that just return a field
