# Active Session

**Update this file at the start and end of every Claude session.**

---

## Current status

Initial project scaffold complete and compiling. `flutter analyze` is clean across all three
packages, build_runner codegen succeeds (run with `--force-jit`), and
`flutter build macos --debug` builds the app. Expenses + Labels(read) are wired end-to-end;
all other features are navigable placeholders.

---

## In progress

—

---

## Completed this session

- [x] `pubspec.yaml` — all runtime + dev deps added; path deps for the two local packages
- [x] `analysis_options.yaml` (root + per-package)
- [x] `packages/database/` — Drift package: `AppDatabase` (schemaVersion 1, seeds 11 default
      labels, `forTesting` ctor), `LabelsTable`/`ExpensesTable`/`MonthlyIncomeTable`/`IncomeEntriesTable`,
      `LabelsDao`/`ExpensesDao`/`IncomeDao`, `*Row` Freezed models, barrel. DAO mutations take
      primitives → drift/companions never leak past the package.
- [x] `packages/design_system/` — tokens (`AppColors`, `AppTextStyles`, `AppSpacing`,
      `AppRadius`, `formatAmd`), `AppTheme.light()`, `SummaryCard`, `EmptyState`, barrel.
- [x] `lib/` shared — domain models (`Expense`, `Label`, `MonthlyIncome`, `IncomeEntry`,
      `NavEvent`), `EventBus` + `AppEvent`, `UserPreferencesService`, `top_toast`, `ExpenseCard`.
- [x] `lib/config/` — get_it/injectable (`injection.dart`, `modules/app_module.dart`),
      `AppRouter` + `OnboardingGuard`.
- [x] Navigation shell — `ShellPage` (3-tab AutoTabsScaffold Home/Expenses/Analytics);
      guarded initial route redirects to Onboarding until completed; Settings/Labels/Income/
      Add/Detail are push routes.
- [x] **Expenses wired** — repository → service (`BehaviorSubject`) → MobX store (optimistic
      add/delete, `navigation$`/`errors$`) → `ExpenseListPage` (Observer list, swipe-delete, FAB)
      + `AddExpensePage` (amount/description/label sheet/date).
- [x] **Labels read-path wired** — repository → `LabelService.labels$` (feeds expense picker + cards).
- [x] Placeholders — Dashboard, Analytics, Income, Settings pages+services; Labels mgmt,
      ExpenseDetail, LabelForm, Onboarding pages.

---

## Next steps (ordered)

0. **DECIDE: where do design tokens live?** The root `CLAUDE.md` now points to
   `lib/core/theme/app_colors.dart` + `lib/core/utils/currency_formatter.dart` (with
   `AppShadows`, `AppAnim`, tabular figures, gradient FABs, Home screen). The current scaffold
   follows `.claude/ui/design_system.md` + `architecture/overview.md` with tokens in
   `packages/design_system/`. Reconcile these two sources before building screens — either
   move/duplicate tokens into `lib/core/theme/` (+ add `AppShadows`/`AppAnim`, `CurrencyFormatter`)
   or update `CLAUDE.md` to point at the design_system package.
1. Labels — full CRUD (create/edit/delete, picker inline-create, `LabelsPage`/`LabelFormPage`).
2. Expenses — `ExpenseDetailPage` edit/delete; search/filter/sort on the list.
3. Income — `IncomeRepository` + `IncomeDao` wiring, `IncomeService`, `MonthlyIncomePage`.
4. Dashboard / Home — `DashboardService` (combineLatest), store, screen per `ui/screens/home.md`.
5. Analytics, Settings, Onboarding (2-step flow, currency + expected income).
6. Tests per `.claude/conventions/testing.md`.

---

## Blockers / notes

- **build_runner: use `dart run build_runner build --force-jit`.** Dart 3.10 + the `sqlite3`
  native build hook break the default AOT build-script compile. `--delete-conflicting-outputs`
  is removed (now default).
- First native build downloads the `sqlite3` prebuilt library (needs network once).
- Resolved versions are newer than the doc snippets: auto_route 11, injectable 3, get_it 9,
  freezed 3, drift 2.34 — code uses their current (non-deprecated) APIs.
- **TestFlight CI scaffolded** (see ADR-006): `.github/workflows/testflight.yml` +
  `ios/fastlane/`. Bundle ID changed `com.example.moneyWise` → `com.moneywise.app`. **Blocked
  on Apple Developer Program enrollment** for team `7795JKVBRG` — the pipeline cannot run
  end-to-end until that's active and the manual steps in `ios/fastlane/README.md` are done
  (App Store Connect app record, API key, match certs repo, GitHub secrets).
