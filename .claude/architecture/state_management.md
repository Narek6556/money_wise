# State Management

## Overview

- **MobX** (`mobx` + `flutter_mobx`) owns all UI state inside Stores
- **RxDart** (`rxdart`) handles cross-layer reactive streams inside Services
- **Provider** bridges a Store into the widget subtree beneath a page

---

## MobX store conventions

### File structure

```dart
// feature_store.dart

part 'feature_store.g.dart';

@injectable
class FeatureStore = _FeatureStore with _$FeatureStore;

abstract class _FeatureStore with Store {
  final FeatureService _service;
  late final StreamSubscription _sub;

  _FeatureStore(this._service) {
    _sub = _service.items$.listen(_onItems);
  }

  // --- State ---

  @readonly
  ObservableList<Entity> _items = ObservableList();

  @readonly
  bool _isLoading = false;

  // --- Computed ---

  @computed
  List<Entity> get sortedItems => _items.toList()
    ..sort((a, b) => b.date.compareTo(a.date));

  // --- Actions ---

  @action
  void _onItems(List<Entity> list) {
    _items = ObservableList.of(list);
  }

  @action
  Future<void> addItem(/* params */) async {
    _isLoading = true;
    try {
      await _service.add(/* params */);
    } finally {
      _isLoading = false;
    }
  }

  // --- Navigation / error streams (not observable state) ---

  final PublishSubject<NavEvent> _navigation = PublishSubject();
  Stream<NavEvent> get navigation$ => _navigation.stream;

  final PublishSubject<String> _errors = PublishSubject();
  Stream<String> get errors$ => _errors.stream;

  // --- Lifecycle ---

  void dispose() {
    _sub.cancel();
    _navigation.close();
    _errors.close();
  }
}
```

### Rules

- Use `@readonly` (not `@observable`) for lists and loadable data — prevents external mutation
- Use `@computed` for anything derived from observables — never compute inside a widget
- `_isLoading` is always a plain `bool`, not a stream
- Navigation events and error messages are `PublishSubject` — **never** `@observable`
- Stores never import repositories or DAOs — only their Service
- Stores never hold `BuildContext` or a router reference
- `dispose()` must cancel every subscription and close every Subject

### Optimistic updates

Every mutation that touches persisted data must follow this pattern:

```dart
@action
Future<void> deleteItem(int id) async {
  final previous = ObservableList.of(_items);
  _items = ObservableList.of(_items.where((e) => e.id != id));
  try {
    await _service.delete(id);
  } catch (_) {
    _items = previous;
    _errors.add('Failed to delete. Please try again.');
  }
}
```

- Snapshot before, restore on failure
- Emit error via `_errors`, not via observable state
- Page shows toast, not an error widget

---

## Page pattern

The page creates the store via `Provider(create:, dispose:)` — no `useMemoized`, no manual dispose hook. The private view widget is a `HookWidget` that reads the store from context and owns all `useEffect` listeners:

```dart
@RoutePage()
class FeaturePage extends HookWidget {
  const FeaturePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider<FeatureStore>(
      create: (_) => getIt<FeatureStore>(),
      dispose: (_, store) => store.dispose(),
      child: const _FeatureView(),
    );
  }
}

class _FeatureView extends HookWidget {
  const _FeatureView();

  @override
  Widget build(BuildContext context) {
    final store = context.read<FeatureStore>();

    // Listen to navigation events
    useEffect(() {
      final sub = store.navigation$.listen((event) {
        switch (event) {
          case NavPop(): context.router.pop();
          case NavPush(:final route): context.router.push(route);
        }
      });
      return sub.cancel;
    }, [store]);

    // Listen to error events
    useEffect(() {
      final sub = store.errors$.listen((msg) => showTopToast(context, msg));
      return sub.cancel;
    }, [store]);

    return Observer(builder: (_) => /* UI */);
  }
}
```

**Never** call `getIt<Store>()` inside a private widget — only in the page's `Provider.create`. Private widgets read the store via `context.read<FeatureStore>()`. Never use `useMemoized` + `Provider.value` for stores.
---

## Use case layer

Stores must NOT inject repositories or services directly. Every store injects **use cases** only.

### Shape

```dart
// lib/features/expenses/domain/use_cases/get_expenses_use_case.dart

@injectable
class GetExpensesUseCase {
  GetExpensesUseCase(this._repository);
  final ExpenseRepository _repository;

  Stream<List<ExpenseDto>> call(DateTime month) =>
      _repository.watchByMonth(month);
}
```

- Annotated `@injectable` — new instance per `getIt<T>()` call
- Single public method named `call()` — makes the instance callable: `_getExpenses(month)`
- Injects exactly **one** repository
- Returns the repository's DTO type — no entity mapping at this layer

### Naming convention

`<Verb><Entity>UseCase`

| Use case | Responsibility |
|---|---|
| `GetExpensesUseCase` | `Stream<List<ExpenseDto>>` filtered by month |
| `AddExpenseUseCase` | Persists a new expense |
| `DeleteExpenseUseCase` | Removes an expense by id |
| `WatchExpenseCacheUseCase` | Subscribes to the RxDart singleton cache |
| `GetLabelsUseCase` | `Stream<List<LabelDto>>` for all labels |

### Store injection

```dart
@injectable
class ExpenseListStore = _ExpenseListStore with _$ExpenseListStore;

abstract class _ExpenseListStore with Store {
  _ExpenseListStore(
    this._getExpenses,
    this._deleteExpense,
    this._getLabels,
  ) {
    _expenseSub = _getExpenses(DateTime.now()).listen(_onExpenses);
    _labelSub = _getLabels().listen(_onLabels);
  }

  final GetExpensesUseCase _getExpenses;
  final DeleteExpenseUseCase _deleteExpense;
  final GetLabelsUseCase _getLabels;
  // ...
}
```

### Reuse across stores

The same use case can be injected into multiple stores:

```dart
// Both DashboardStore and ExpenseListStore inject GetExpensesUseCase
// They map the same ExpenseDto to their own screen-specific entity
```

---

## DTO return types and screen-specific entities

Repositories and use cases return **DTO types** — not a shared domain model.

### Repository returns DTO

```dart
// data/expense_repository.dart
Stream<List<ExpenseDto>> watchByMonth(DateTime month) =>
    _dao.watchByMonth(month).map((rows) => rows.map(ExpenseDto.fromRow).toList());
```

### Each screen maps to its own entity

```dart
// dashboard/domain/entities/dashboard_expense.dart
@freezed
class DashboardExpense with _$DashboardExpense {
  const factory DashboardExpense({
    required int id,
    required int amount,
    required int labelId,
    required DateTime date,
  }) = _DashboardExpense;

  factory DashboardExpense.fromDto(ExpenseDto dto) => DashboardExpense(
        id: dto.id,
        amount: dto.amount,
        labelId: dto.labelId,
        date: dto.date,
      );
}
```

- Different screens consuming the same use case may have entirely different entity shapes — this is expected
- Do **not** add fields a screen does not need
- Revisit toward a shared entity only if 5+ screens converge on near-identical mappers

---

## RxDart singleton cache

For data shared across multiple stores (large or frequently re-queried datasets):

```dart
// shared/cache/expense_cache.dart

@lazySingleton
class ExpenseCache {
  final BehaviorSubject<List<ExpenseDto>> _subject =
      BehaviorSubject.seeded([]);

  ValueStream<List<ExpenseDto>> get stream => _subject.stream;

  void update(List<ExpenseDto> expenses) => _subject.add(expenses);
}
```

- `@lazySingleton` — one instance for the app's lifetime
- Exposes `ValueStream` (not `BehaviorSubject`) — callers cannot push values
- Never injected into stores directly — always accessed via a dedicated use case:

```dart
@injectable
class WatchExpenseCacheUseCase {
  WatchExpenseCacheUseCase(this._cache);
  final ExpenseCache _cache;

  Stream<List<ExpenseDto>> call() => _cache.stream;
}
```

- Store subscribes in constructor, maps `ExpenseDto` to its local entity, cancels in `dispose()`



---

## RxDart stream patterns

### BehaviorSubject (service level only)

```dart
// In a Service — replays the last value to new subscribers
final BehaviorSubject<List<Expense>> _expenses = BehaviorSubject.seeded([]);
Stream<List<Expense>> get expenses$ => _expenses.stream;
```

- `BehaviorSubject` never lives in a Store or Repository
- Seeded with `[]` so subscribers never receive null on first listen
- Close in `dispose()` only if the service is scoped (Services are `@singleton` so they live forever)

### Combining streams (Dashboard and Analytics)

```dart
// DashboardService
Stream<DashboardState> get state$ => Rx.combineLatest3(
  _expenseService.expenses$,
  _incomeService.monthlyIncome$,
  _labelService.labels$,
  (expenses, income, labels) => _compute(expenses, income, labels),
);
```

Use `combineLatest` when the output depends on multiple independent streams. The combined stream fires whenever any input fires.

### PublishSubject (one-shot events)

```dart
// For navigation triggers and error messages
final PublishSubject<NavEvent> _navigation = PublishSubject();
```

- No replay — subscriber only gets events emitted after they subscribe
- Always used for: navigation, toast errors, one-shot UI events

### EventBus (cross-feature)

```dart
// shared/services/event_bus.dart
@freezed
sealed class AppEvent with _$AppEvent {
  const factory AppEvent.expenseAdded(Expense expense) = ExpenseAdded;
  const factory AppEvent.expenseUpdated(Expense expense) = ExpenseUpdated;
  const factory AppEvent.expenseDeleted(int id) = ExpenseDeleted;
  const factory AppEvent.labelDeleted(int id) = LabelDeleted;
}

@singleton
class EventBus {
  final PublishSubject<AppEvent> _subject = PublishSubject();
  Stream<AppEvent> get events$ => _subject.stream;
  void emit(AppEvent event) => _subject.add(event);
}
```

- Services emit events to the bus after a successful persist
- Other services subscribe in their constructor to react to related changes
- Stores and widgets never emit to the bus

---

## ObservableList

- Always create via `ObservableList.of(list)` — never assign a plain List to an `ObservableList` field
- When replacing the full list (e.g. on stream update): `_items = ObservableList.of(incoming)`
- When rolling back: `_items = previous` where `previous = ObservableList.of(_items)` was snapshotted first
- Never call `.add()` / `.remove()` on an `ObservableList` for optimistic updates — replace the whole list to keep diffing predictable

---

## reaction / autorun

Avoid `reaction` and `autorun` inside stores. Prefer explicit subscriptions in the constructor. Only use `reaction` for cases where a store must respond to one observable changing and triggering a side effect that isn't naturally expressed as a stream.
