# Navigation (auto_route)

## Router setup

```dart
// lib/config/router/app_router.dart

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: OnboardingRoute.page, initial: true, guards: [OnboardingGuard]),
    AutoRoute(page: ShellRoute.page, children: [
      AutoRoute(page: DashboardRoute.page),
      AutoRoute(page: ExpenseListRoute.page),
      AutoRoute(page: AnalyticsRoute.page),
    ]),
    AutoRoute(page: AddExpenseRoute.page),
    AutoRoute(page: ExpenseDetailRoute.page),
    AutoRoute(page: MonthlyIncomeRoute.page),
    AutoRoute(page: LabelsRoute.page),
    AutoRoute(page: LabelFormRoute.page),
    AutoRoute(page: SettingsRoute.page),
  ];
}
```

The `ShellRoute` wraps the three bottom-tab pages. Pages outside the shell (AddExpense, MonthlyIncome, etc.) push over the shell.

---

## Page annotation

Every navigable page must be annotated:

```dart
@RoutePage()
class AddExpensePage extends HookWidget {
  const AddExpensePage({super.key});
  // ...
}
```

Run build_runner after adding or removing `@RoutePage()`:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## Navigating from widgets

Always use `context.router` — never `Navigator` directly.

```dart
// Push a new screen
context.router.push(AddExpenseRoute());

// Push with params
context.router.push(ExpenseDetailRoute(id: expense.id));

// Pop
context.router.pop();

// Replace current route
context.router.replace(const DashboardRoute());

// Pop until a specific route
context.router.popUntilRouteWithName(DashboardRoute.name);
```

---

## Navigating from stores

Stores never hold `BuildContext`. Navigation is triggered via `PublishSubject<NavEvent>`:

```dart
// shared/domain/models/nav_event.dart
@freezed
sealed class NavEvent with _$NavEvent {
  const factory NavEvent.pop() = NavPop;
  const factory NavEvent.openExpenseDetail(int id) = NavOpenExpenseDetail;
  const factory NavEvent.openAddExpense() = NavOpenAddExpense;
  const factory NavEvent.openMonthlyIncome(String month) = NavOpenMonthlyIncome;
}
```

Store emits:
```dart
_navigation.add(const NavEvent.pop());
_navigation.add(NavEvent.openExpenseDetail(id: expense.id));
```

Page listens:
```dart
useEffect(() {
  final sub = store.navigation$.listen((event) {
    switch (event) {
      case NavPop():               context.router.pop();
      case NavOpenExpenseDetail(): context.router.push(ExpenseDetailRoute(id: event.id));
      case NavOpenAddExpense():    context.router.push(AddExpenseRoute());
      case NavOpenMonthlyIncome(): context.router.push(MonthlyIncomeRoute(month: event.month));
    }
  });
  return sub.cancel;
}, [store]);
```

---

## Route guards

```dart
// lib/config/router/guards/onboarding_guard.dart

@singleton
class OnboardingGuard extends AutoRouteGuard {
  OnboardingGuard(this._prefs);
  final UserPreferencesService _prefs;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (_prefs.onboardingComplete) {
      resolver.next();          // proceed to shell
    } else {
      resolver.redirect(const OnboardingRoute());
    }
  }
}
```

The guard is `@singleton` and injected via get_it. Register it in `AppModule`.

---

## Bottom navigation shell

```dart
// lib/features/shell/presentation/pages/shell_page.dart

@RoutePage()
class ShellPage extends HookWidget {
  const ShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tabsRouter = AutoTabsRouter.of(context);
    return Scaffold(
      body: const AutoRouter(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tabsRouter.activeIndex,
        onDestinationSelected: tabsRouter.setActiveIndex,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.list_outlined), label: 'Expenses'),
          NavigationDestination(icon: Icon(Icons.bar_chart_outlined), label: 'Analytics'),
        ],
      ),
    );
  }
}
```

---

## Passing results back

When Add Expense or a modal needs to return a value to the calling screen, use `context.router.pop(result)`:

```dart
// In the modal
context.router.pop(createdLabel);

// In the caller
final label = await context.router.push<Label>(LabelFormRoute());
if (label != null) store.onLabelCreated(label);
```
