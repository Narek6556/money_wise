# CLAUDE.md — MoneyWise

This file provides persistent context for Claude Code sessions on the MoneyWise Flutter project.
Read this before making any changes.

---

## Project

**MoneyWise** — offline-first personal finance Flutter app (AMD currency).
Fully local, no backend. Backend sync may be added in future — architecture must not resist it.

---

## Tech Stack

| Concern | Package |
|---|---|
| State management | `mobx` + `flutter_mobx` |
| Cross-service reactivity | `rxdart` |
| Dependency injection | `get_it` + `injectable` |
| Local database | `drift` (in `packages/database/`) |
| Lightweight preferences | `shared_preferences` |
| Navigation | `auto_route` |
| Widget lifecycle | `flutter_hooks` |
| Immutable models | `freezed` |
| Provider bridge | `provider` |

---

## Non-Negotiable Rules

### Widget Rules
- NEVER use `StatefulWidget` anywhere in `lib/`
- NEVER use `StatelessWidget` anywhere in `lib/` — use `HookWidget` always
- `StatelessWidget` is only allowed in `packages/design_system/`
- Every page widget uses `@RoutePage()` and extends `HookWidget`
- Private widgets within a page are prefixed with `_` and defined in the same file

### Page Pattern — always exactly this shape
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
```

The private view widget is a `HookWidget` and owns all `useEffect` listeners:

```dart
class _FeatureView extends HookWidget {
  const _FeatureView();

  @override
  Widget build(BuildContext context) {
    final store = context.read<FeatureStore>();

    useEffect(() {
      final sub = store.navigation$.listen((event) {
        switch (event) {
          case NavPop(): context.router.pop();
          case NavPush(:final route): context.router.push(route);
        }
      });
      return sub.cancel;
    }, [store]);

    useEffect(() {
      final sub = store.errors$.listen((msg) => showTopToast(context, msg));
      return sub.cancel;
    }, [store]);

    return Observer(builder: (_) => /* UI */);
  }
}
```

### Layer Rules
- Stores NEVER import DAOs or Repositories
- Stores NEVER hold `BuildContext` or router references
- Navigation from stores uses `PublishSubject<NavEvent>` — the page listens via `useEffect`
- Services own all `BehaviorSubject`s — never stores, never repositories
- Drift streams never leak past the DAO layer
- `*Row` Freezed models (from `packages/database/`) never appear past the Repository layer
- The main app has ZERO direct `drift` dependency — only imports `money_wise_database`

### Widget Promotion
- Default: widget is private `_WidgetName` in its page file
- Reused across pages in same feature → `feature/presentation/widgets/`
- Reused across features → `lib/shared/widgets/`
- Shared widgets are dumb — no store access, typed params only

---

## Directory Structure

```
money_wise/
├── packages/
│   ├── design_system/         # UI primitives — StatelessWidget only
│   └── database/              # Drift tables, DAOs, Freezed Row models
│       └── lib/
│           ├── src/
│           │   ├── tables/
│           │   ├── daos/
│           │   └── models/    # *Row Freezed models
│           └── database.dart  # barrel export
└── lib/
    ├── config/
    │   ├── di/                # get_it modules + injection setup
    │   └── router/            # AppRouter (auto_route)
    ├── shared/
    │   ├── domain/models/     # Freezed domain entities (Transaction, Account, etc.)
    │   ├── services/
    │   │   └── event_bus.dart
    │   └── widgets/           # Cross-feature shared HookWidgets
    ├── core/
    │   └── preferences/
    │       └── user_preferences_service.dart
    └── features/
        ├── dashboard/
        ├── transactions/
        ├── accounts/
        └── settings/
```

### Feature Template

```
feature_name/
├── data/
│   └── feature_repository.dart    # maps *Row → domain model
├── domain/
│   └── feature_service.dart       # BehaviorSubject, business logic
└── presentation/
    ├── pages/
    │   └── feature_page.dart      # HookWidget + Provider setup
    ├── store/
    │   └── feature_store.dart     # MobX store
    └── widgets/                   # feature-internal only
```

---

## Data Flow

```
Drift Table row
    ↓ _toRow()               [DAO]
*Row (Freezed)
    ↓ Entity.fromRow()       [Repository]
Domain Entity (Freezed)
    ↓ BehaviorSubject        [Service]
Stream<List<Entity>>
    ↓ .listen()              [MobX Store]
ObservableList<Entity>
    ↓ Observer()             [Widget]
```

---

## MobX Store Pattern

```dart
@injectable
class FeatureStore = _FeatureStore with _$FeatureStore;

abstract class _FeatureStore with Store {
  final FeatureService _service;
  late final StreamSubscription _sub;

  _FeatureStore(this._service) {
    _sub = _service.items$.listen(_onItems);
  }

  @readonly
  ObservableList<Entity> _items = ObservableList();

  @readonly
  bool _isLoading = false;

  @computed
  List<Entity> get filtered => /* derived from observables */;

  @action
  void _onItems(List<Entity> list) => _items = ObservableList.of(list);

  @action
  Future<void> doSomething() async {
    _isLoading = true;
    await _service.doSomething();
    _isLoading = false;
  }

  void dispose() => _sub.cancel();
}
```

---

## Optimistic Update Pattern

All mutating actions (add, edit, delete) must apply the change to the local observable immediately, then persist in the background. If the operation fails, the observable is rolled back to its previous value and an error toast is emitted via `PublishSubject`.

```dart
// In store:
@readonly
ObservableList<Expense> _expenses = ObservableList();

final PublishSubject<String> _errors = PublishSubject();
Stream<String> get errors$ => _errors.stream;

@action
Future<void> deleteExpense(int id) async {
  // 1. Snapshot current state
  final previous = ObservableList.of(_expenses);

  // 2. Apply optimistic update immediately
  _expenses = ObservableList.of(_expenses.where((e) => e.id != id));

  try {
    // 3. Persist
    await _service.deleteExpense(id);
  } catch (_) {
    // 4. Rollback + notify
    _expenses = previous;
    _errors.add('Failed to delete expense. Please try again.');
  }
}
```

The page listens to `errors$` via `useEffect` and shows a top toast:

```dart
useEffect(() {
  final sub = store.errors$.listen((message) {
    showTopToast(context, message); // app-wide shared widget
  });
  return sub.cancel;
}, [store]);
```

**Rules:**
- Every `@action` that mutates data must snapshot before and rollback on failure
- Error messages are emitted via `PublishSubject<String> _errors` — never stored as observable state
- Toast display is the page's responsibility — stores never hold `BuildContext`
- The rollback restores the exact previous snapshot, not a re-fetch from service

---

## RxDart Conventions

- `BehaviorSubject` — service-level streams, replays last value
- `PublishSubject` — one-shot events (navigation, errors)
- `Rx.combineLatest2` — aggregating streams (Dashboard only)
- `EventBus` — cross-service domain events, avoids direct service coupling

### EventBus Events (sealed Freezed)
```dart
@freezed
sealed class AppEvent with _$AppEvent {
  const factory AppEvent.expenseAdded(Expense expense) = ExpenseAdded;
  const factory AppEvent.expenseUpdated(Expense expense) = ExpenseUpdated;
  const factory AppEvent.expenseDeleted(int id) = ExpenseDeleted;
}
```

---

## Navigation Pattern

Always use `context.router` — never `Navigator` directly.

```dart
context.router.push(TransactionDetailRoute(id: id));
context.router.pop();
context.router.replace(const DashboardRoute());
```

Store-triggered navigation:
```dart
// Store emits:
_navigation.add(const NavEvent.pop());

// Page listens (in HookWidget build):
useEffect(() {
  final sub = store.navigation$.listen((event) {
    switch (event) {
      case NavPop(): context.router.pop();
      case NavOpenDetail(:final id): context.router.push(...);
    }
  });
  return sub.cancel;
}, [store]);
```

---

## DI Conventions

| Scope | Annotation | Used for |
|---|---|---|
| App lifetime | `@singleton` | Services, EventBus, DAOs, AppDatabase |
| Per page | `@injectable` | Stores |
| Module | `@module` | DB, Router, SharedPreferences |

Run `dart run build_runner build --delete-conflicting-outputs` after adding/modifying injectable annotations.

---

## Code Generation

After modifying any of the following, run build_runner:
- Drift tables or DAOs → run in `packages/database/`
- Freezed models → run in the relevant package/directory
- MobX stores (`@observable`, `@action`, `@computed`) → run in `lib/`
- auto_route pages (`@RoutePage`) → run in `lib/`

```bash
# In packages/database/
dart run build_runner build --delete-conflicting-outputs

# In lib/
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## Features (v1)

| Feature | Has data/ | Has domain/ | Notes |
|---|---|---|---|
| Dashboard | No | Yes (`DashboardService`) | Aggregates expenses + income + labels via `Rx.combineLatest`; computes total expenses, savings (estimated/actual), savings goal progress |
| Expenses | Yes | Yes (`ExpenseService`) | Add / edit / delete expenses with label + date; emits `ExpenseAdded`, `ExpenseUpdated`, `ExpenseDeleted` EventBus events |
| Income | Yes | Yes (`IncomeService`) | Manages `MonthlyIncome` (expected income, savings goal) and multiple `IncomeEntry` records per month; actual income = sum of entries |
| Labels | Yes | Yes (`LabelService`) | Global label CRUD (name, color, icon); supports inline creation during expense entry; no nav tab in MVP — managed via Settings and expense form |
| Analytics | No | Yes (`AnalyticsService`) | Derives label breakdowns (total + % of monthly expenses) and savings rate; combines expense + income streams; no own data layer |
| Settings | No | Yes (`SettingsService`) | Wraps `UserPreferencesService`; hosts label management UI |

---

## What NOT To Do

- Do not put `BehaviorSubject` in a Store — it belongs in a Service
- Do not import a DAO or Repository in a Store
- Do not use `Navigator.of(context)` — use `context.router`
- Do not create a `StatefulWidget` anywhere in `lib/`
- Do not put business logic in a Repository — it maps data only
- Do not use raw `SharedPreferences` outside `UserPreferencesService`
- Do not let `*Row` models appear in domain services, stores, or widgets
- Do not add a widget to `shared/widgets/` unless it is used in 2+ features
- Do not call `getIt<Store>()` inside a private widget — only in the page's `Provider.create`
- Do not use `useMemoized` + `Provider.value` for stores — use `Provider(create:, dispose:)` instead