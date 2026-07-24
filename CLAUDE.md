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
- Private widgets within a page (or within a `presentation/widgets/` file) are prefixed with `_` and defined in the same file as the widget that uses them
- **Page widgets must stay small.** A page file contains page/Scaffold *structure* only — composing named section widgets. It must not contain a page-wide `Observer`, inline section UI, or store-field prop-drilling into child widgets. See "Page Composition & Observer Scoping" below — this is a hard rule, not a style preference.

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
- **Navigation and modals: stores inject `AppNavigator` directly** and call small, single-purpose methods on it (`push`, `showModal`, `selectShellTab`, `pop`, `showSuccessToast`, `showErrorToast`). `AppNavigator` is a `@singleton` — it holds no `BuildContext` itself, resolving one internally via the root navigator key (or a registered `TabsRouter` for shell-tab switches). This is the standard pattern for all new store navigation — see "Navigation Pattern" below. The legacy `PublishSubject<NavEvent>` + page-`useEffect` pattern still exists on some stores; prefer migrating a store to `AppNavigator` fully rather than mixing both.
- Services own all `BehaviorSubject`s — never stores, never repositories
- Drift streams never leak past the DAO layer
- `*Row` Freezed models (from `packages/database/`) never appear past the Repository layer
- The main app has ZERO direct `drift` dependency — only imports `money_wise_database`

### Widget Promotion
- Default: widget is private `_WidgetName` in its page file
- **A page composed of multiple independent sections (cards, lists, summaries) is split into named widgets in `feature/presentation/widgets/`, even if none of them is reused elsewhere.** The goal is Observer-rebuild scoping and page readability, not just reuse — see "Page Composition & Observer Scoping" below
- Reused across pages in same feature → `feature/presentation/widgets/`
- Reused across features → `lib/shared/widgets/`
- Shared widgets (`lib/shared/widgets/`) are dumb — no store access, typed params only
- Feature-scoped section widgets (`feature/presentation/widgets/`) MAY call `context.read<FeatureStore>()` directly — they are not "dumb", they belong to one page

---

## Page Composition & Observer Scoping

**Crucial rule.** Large pages must not be one giant `build()` method with a single page-wide `Observer` wrapping everything. Split each independent section into its own widget file under `feature/presentation/widgets/`. Each section widget:
- Reads its store itself via `context.read<FeatureStore>()` — no constructor prop-drilling of store fields/callbacks from the page
- Wraps only the piece of UI that actually needs to react to store changes in its own `Observer` (never one Observer around unrelated sibling content)
- Is `const`-constructible with no parameters when possible, so the page can compose it declaratively

The page widget itself becomes pure structure: `Scaffold` → layout container (`CustomScrollView`/slivers, see below) → a list of section widgets in order. No `Observer` at the page level, no inline section UI, no store-field reads at the page level (the page's own `useEffect`s are limited to one-shot streams the store still exposes, e.g. `errors$` for toasts).

```dart
// dashboard_page.dart — page contains structure only
return Scaffold(
  floatingActionButton: const DashboardFab(),          // owns its own Observer
  body: CustomScrollView(
    slivers: [
      SliverToBoxAdapter(child: const DashboardMonthSelector()),
      SliverToBoxAdapter(child: const ExpectedIncomeCard()),
      SliverToBoxAdapter(child: const SavingsSection()),
      SliverToBoxAdapter(child: const RecentExpensesSection()),
    ],
  ),
);

// dashboard/presentation/widgets/expected_income_card.dart
class ExpectedIncomeCard extends HookWidget {
  const ExpectedIncomeCard({super.key});
  @override
  Widget build(BuildContext context) {
    final store = context.read<DashboardStore>();
    return Observer(
      builder: (context) => MiniSummaryCard(
        amount: store.expectedIncome,
        onTap: store.onExpectedIncomeTap,
      ),
    );
  }
}
```

Why: a page-wide `Observer` rebuilds the *entire* page subtree on every observable change anywhere in the store — expensive and defeats MobX's fine-grained reactivity. Per-widget Observers rebuild only the section that actually changed.

### Scrollable pages use `CustomScrollView` + slivers, not `SingleChildScrollView`
`SingleChildScrollView` lays out and keeps its entire child subtree alive regardless of what's on screen. Every scrollable feature page (Dashboard, Expenses, etc.) uses `CustomScrollView` with `SliverPadding`/`SliverToBoxAdapter`/`SliverList` instead, so off-screen content is not built/kept alive unnecessarily. Wrap the top padding (page title, status-bar clearance) in the first `SliverPadding`; use a trailing `SliverToBoxAdapter(child: SizedBox(height: ...))` for bottom clearance (e.g. above a FAB) instead of scroll-view-level padding.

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

Widgets that hold a real `BuildContext` (pages, section widgets) use `context.router` — never `Navigator` directly:

```dart
context.router.push(TransactionDetailRoute(id: id));
context.router.pop();
context.router.replace(const DashboardRoute());
```

**Stores inject `AppNavigator` and call it directly** for pushing routes or opening modals — no `PublishSubject<NavEvent>`, no page-level `useEffect` navigation listener. Each navigation action is a small, single-purpose store method:

```dart
// dashboard_store.dart
_DashboardStore(this._expenseService, /* ...other deps..., */ this._appNavigator);

final AppNavigator _appNavigator;

void openAddExpense() => _appNavigator.push(const AddExpenseRoute());

void openExpenseDetail(int id) =>
    _appNavigator.push(ExpenseDetailRoute(id: id));

void onExpectedIncomeTap() => _appNavigator.showModal<void>(
      builder: (_) => ExpectedIncomeSheet(
        initialMonth: _selectedMonth,
        initialAmount: _expectedIncome,
        onSave: (month, amount) => setExpectedIncome(month: month, amount: amount),
      ),
    );

// Switching a shell tab (e.g. "see all" jumping from Dashboard to Expenses):
void seeAllExpenses() => _appNavigator.selectShellTab(1);
```

`AppNavigator` (`lib/config/router/app_navigator.dart`, `@singleton`) wraps the root `AppRouter`, resolving a `BuildContext` internally via `navigatorKey.currentContext` — it never leaks a `BuildContext` into the store. It exposes `push`, `pop`, `showModal`, `showSuccessToast`, `showErrorToast`, and shell-tab helpers (`registerShellTabs`/`unregisterShellTabs`/`selectShellTab`, registered by `AppBottomNav` since a `TabsRouter` is scoped to the shell's widget subtree and isn't reachable from the root context).

Error toasts still go through the store's own `PublishSubject<String> errors$`, listened to by the page's `useEffect` (see Optimistic Update Pattern) — `AppNavigator` is for navigation/modals, not the optimistic-update error flow.

The `NavEvent` sealed union + page-level `navigation$` listener still exists on some older stores (e.g. `ExpenseStore`). Treat it as legacy: new stores use `AppNavigator`, and a store should not mix both patterns.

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
- Do not call `getIt<Store>()` inside a widget — only in the page's `Provider.create`. Section widgets get the store via `context.read<Store>()`, never `getIt`
- Do not use `useMemoized` + `Provider.value` for stores — use `Provider(create:, dispose:)` instead
- Do not put page section UI inline in the page's `build()` — extract it to `feature/presentation/widgets/`
- Do not wrap a whole page (or a whole section containing unrelated pieces) in one `Observer` — scope each `Observer` to the smallest rebuildable unit
- Do not use `SingleChildScrollView` for a scrollable feature page — use `CustomScrollView` + slivers
- Do not add a new store dependency on `PublishSubject<NavEvent>` for push/modal navigation — inject `AppNavigator` instead