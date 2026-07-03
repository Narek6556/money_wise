# Architecture Overview

## Monorepo layout

```
money_wise/                          # Flutter app
├── packages/
│   ├── database/                    # Drift package — the only place drift is imported
│   │   ├── pubspec.yaml
│   │   └── lib/
│   │       ├── src/
│   │       │   ├── tables/          # Drift table definitions
│   │       │   ├── daos/            # DAO classes (@DriftAccessor)
│   │       │   └── models/          # Freezed *Row models generated from table rows
│   │       └── money_wise_database.dart  # barrel export
│   └── design_system/               # Pure Flutter UI primitives
│       └── lib/
│           └── src/
│               ├── tokens/          # colors, spacing, typography constants
│               ├── theme/           # AppTheme, ThemeData builder
│               └── widgets/         # StatelessWidget components only
├── lib/
│   ├── main.dart
│   ├── app.dart                     # MaterialApp + router setup
│   ├── config/
│   │   ├── di/                      # get_it modules + injectable bootstrap
│   │   │   ├── injection.dart       # configureDependencies()
│   │   │   └── modules/             # @module classes for DB, prefs, router
│   │   └── router/
│   │       ├── app_router.dart      # @AutoRouterConfig
│   │       └── app_router.gr.dart   # generated
│   ├── core/
│   │   └── preferences/
│   │       └── user_preferences_service.dart  # SharedPreferences wrapper
│   ├── shared/
│   │   ├── domain/
│   │   │   └── models/              # Freezed domain entities (Expense, Label, etc.)
│   │   ├── services/
│   │   │   └── event_bus.dart       # AppEvent sealed class + EventBus singleton
│   │   └── widgets/                 # HookWidgets reused across 2+ features
│   └── features/
│       ├── dashboard/
│       ├── expenses/
│       ├── income/
│       ├── labels/
│       ├── analytics/
│       └── settings/
└── test/
    ├── features/
    └── shared/
```

---

## Layer boundaries

```
┌─────────────────────────────────────────┐
│  Presentation (pages, stores, widgets)  │
│  - Provider(create:, dispose:) pages    │
│  - MobX stores (@injectable)            │
│  - Observer() for reactive rebuilds     │
│  - Screen-specific Freezed entities     │
└────────────────┬────────────────────────┘
                 │ injects and calls use cases
┌────────────────▼────────────────────────┐
│  Use Cases (@injectable)                │
│  - Single call() method per class       │
│  - Injects exactly one repository       │
│  - Returns Stream<Dto> or Future        │
│  - Reusable across multiple stores      │
└────────────────┬────────────────────────┘
                 │ calls repository methods
┌────────────────▼────────────────────────┐
│  Data (repositories + caches)           │
│  - Maps *Row → DTO (no domain entity)   │
│  - @lazySingleton repositories          │
│  - @lazySingleton RxDart caches         │
│  - No business logic                    │
└────────────────┬────────────────────────┘
                 │ drift streams and futures
┌────────────────▼────────────────────────┐
│  Database (packages/database/)          │
│  - Drift tables and DAOs                │
│  - *Row Freezed models                  │
│  - AppDatabase singleton                │
└─────────────────────────────────────────┘
```

**Cross-cutting rules:**
- Each layer only imports the layer directly below it
- Stores inject use cases only — never repositories, caches, or DAOs directly
- `*Row` models stop at the Repository — never seen in Use Cases, Stores, or Widgets
- Repositories return DTOs — not shared domain entities
- Each screen defines its own Freezed entity mapped from a DTO via `fromDto()`
- Drift streams stop at the DAO — Repositories return `Stream<List<Dto>>` using `.map()`
- The main app imports `money_wise_database` (the package), never `drift` directly

---

## Feature folder template

```
feature_name/
├── data/
│   └── feature_repository.dart     # *Row → DTO mapping, exposes Stream<Dto>
├── domain/
│   ├── use_cases/
│   │   ├── get_feature_use_case.dart    # @injectable, call() → Stream<Dto>
│   │   └── add_feature_use_case.dart    # @injectable, call() → Future<void>
│   └── entities/
│       └── feature_entity.dart          # screen-specific Freezed model + fromDto()
└── presentation/
    ├── pages/
    │   └── feature_page.dart       # @RoutePage() HookWidget with Provider(create:,dispose:)
    ├── store/
    │   └── feature_store.dart      # @injectable MobX store, injects use cases only
    └── widgets/                    # private widgets for this feature only
```

Dashboard and Analytics have no `data/` layer — they consume shared use cases from other features.

---

## Dependency direction (never reversed)

```
Widget → Store → UseCase → Repository → DAO → Database
                              ↑
                           Cache (RxDart @lazySingleton,
                           accessed only via WatchXCacheUseCase)
```

An arrow means "imports and calls". The reverse is never true. Stores never skip the use case layer to call repositories or caches directly.
