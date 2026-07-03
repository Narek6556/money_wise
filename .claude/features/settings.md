# Feature: Settings

Settings is the app-wide configuration entry point. It has no own data layer — it wraps `UserPreferencesService` and provides navigation to label management.

---

## Screens

- `SettingsPage`

---

## Content

| Setting | Description |
|---|---|
| Labels | Navigate to `LabelsPage` for label CRUD |
| Currency | Display and change the preferred currency (AMD default) |
| Default Savings Goal | Set a savings goal that applies to all months without an explicit goal |
| Theme | Dark / Light / System (backlog — not in MVP) |

---

## Architecture

**No data layer.** Settings reads/writes through `UserPreferencesService` (SharedPreferences) and routes to other features.

**Service:** `SettingsService`

- Wraps `UserPreferencesService`
- Exposes typed getters/setters for currency, default savings goal

**Layer:** `features/settings/`

```
settings/
├── domain/
│   └── settings_service.dart      # wraps UserPreferencesService
└── presentation/
    ├── pages/
    │   └── settings_page.dart
    └── store/
        └── settings_store.dart
```

---

## Navigation Out

- "Labels" row → `context.router.push(const LabelsRoute())`

---

## Notes

- Currency is currently AMD only in MVP; the preference field is present for future multi-currency support
- Default savings goal feeds into `IncomeService` when a month has no explicit goal set
- Settings does not appear in the bottom tab bar — it is accessible via an icon in the app bar or similar surface
