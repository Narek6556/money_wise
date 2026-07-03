# Dependency Injection (get_it + injectable)

## Setup

```dart
// lib/config/di/injection.dart
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'injection.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() => getIt.init();
```

```dart
// lib/main.dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const App());
}
```

---

## Scope annotations

| Annotation | Lifetime | Used for |
|---|---|---|
| `@singleton` | App lifetime | EventBus, AppDatabase |
| `@lazySingleton` | App lifetime, created on first use | Repositories, Caches, UserPreferencesService |
| `@injectable` | New instance per `getIt<T>()` call | MobX Stores, Use Cases |
| `@module` | — | External dependencies (DB, prefs, router) |

**Never** use `@singleton` for Stores or Use Cases — each page creates its own Store instance, and Use Cases are stateless so a new instance per injection is correct.

---

## Module file (external dependencies)

```dart
// lib/config/di/modules/app_module.dart
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:money_wise_database/money_wise_database.dart';

@module
abstract class AppModule {
  @singleton
  AppDatabase get database => AppDatabase();

  @preResolve   // async — awaited during configureDependencies()
  @singleton
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();
}
```

The `@preResolve` annotation ensures async dependencies are resolved before the app starts.

---

## Registration examples

```dart
// DAO — registered via AppDatabase, not annotated separately
// DAOs are accessed as: getIt<AppDatabase>().expensesDao

// Repository
@lazySingleton
class ExpenseRepository {
  ExpenseRepository(this._dao);        // injected by get_it
  final ExpensesDao _dao;
}

// RxDart cache (shared across stores)
@lazySingleton
class ExpenseCache {
  final BehaviorSubject<List<ExpenseDto>> _subject = BehaviorSubject.seeded([]);
  ValueStream<List<ExpenseDto>> get stream => _subject.stream;
  void update(List<ExpenseDto> expenses) => _subject.add(expenses);
}

// Use case — @injectable, single call() method, one repository
@injectable
class GetExpensesUseCase {
  GetExpensesUseCase(this._repository);
  final ExpenseRepository _repository;
  Stream<List<ExpenseDto>> call(DateTime month) => _repository.watchByMonth(month);
}

@injectable
class WatchExpenseCacheUseCase {
  WatchExpenseCacheUseCase(this._cache);
  final ExpenseCache _cache;
  Stream<List<ExpenseDto>> call() => _cache.stream;
}

// Store — injects use cases only, never repositories directly
@injectable
class ExpenseListStore {
  ExpenseListStore(this._getExpenses, this._deleteExpense);
  final GetExpensesUseCase _getExpenses;
  final DeleteExpenseUseCase _deleteExpense;
}
```

---

## Accessing DAOs

DAOs are not registered independently. Access them through the database singleton:

```dart
// In a @module or factory:
@lazySingleton
ExpensesDao expensesDao(AppDatabase db) => db.expensesDao;
```

Or inject `AppDatabase` into the repository and access `db.expensesDao` directly. The second pattern is acceptable for repositories.

---

## Using getIt in pages

```dart
// Only in the page's Provider.create — never inside private widgets
Provider<ExpenseListStore>(
  create: (_) => getIt<ExpenseListStore>(),
  dispose: (_, store) => store.dispose(),
  child: const _ExpenseListView(),
)
```

Private widgets receive the store via `context.read<ExpenseListStore>()` — they never call `getIt` directly. Never use `useMemoized` + `Provider.value` for stores.

---

## Build runner

```bash
# Run from lib/ after adding/modifying any injectable annotation
flutter pub run build_runner build --delete-conflicting-outputs
```

injectable generates `injection.config.dart` — commit it, never edit it manually.
