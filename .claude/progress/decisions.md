# Architecture Decision Records

---

## ADR-001: MobX over Riverpod (or BLoC)

**Date:** 2026-06

**Decision:** Use `mobx` + `flutter_mobx` for UI state management.

**Context:** Three realistic options for a Flutter app of this size:
- **Riverpod** — excellent DI, reactive, no codegen overhead for most cases
- **BLoC** — explicit, boilerplate-heavy, good for teams
- **MobX** — codegen-based reactivity, minimal boilerplate for observable state

**Rationale:**
- MobX's `@computed` makes derived state (filtered expense lists, savings calculations) trivial — no selector boilerplate
- `ObservableList` gives automatic granular rebuilds without manual diffing
- `@action` + optimistic update pattern is clean and readable
- `flutter_mobx`'s `Observer` wraps exactly the widget that needs to rebuild — no overly broad rebuilds
- The codebase is solo/small-team, so the codegen overhead is acceptable

**Trade-offs accepted:**
- Requires `build_runner` after every store change
- `*.g.dart` files must be committed
- Harder to test than pure functions (need to manage observability in tests)

**What we rejected:**
- Riverpod: would have been fine, but MobX's observable/computed pattern was preferred for this domain
- BLoC: too much boilerplate for a solo project

---

## ADR-002: Drift in a separate package (`packages/database/`)

**Date:** 2026-06

**Decision:** Drift lives in `packages/database/` (a separate Flutter package), not in `lib/`.

**Context:** Drift imports (`package:drift/drift.dart`) are used in table definitions, DAOs, and the database class. These must not bleed into the feature layer.

**Rationale:**
- Hard package boundary prevents `*Row` models and Drift types from leaking into stores or widgets — the compiler enforces it
- Main app `pubspec.yaml` has zero `drift` dependency — only `money_wise_database`
- Easier to swap the database implementation in future without touching feature code
- `build_runner` for Drift runs separately from the main app's codegen — faster iteration
- Matches the intended architecture: DAO streams stop at the package boundary

**Trade-offs accepted:**
- Two `pubspec.yaml` files to maintain
- Two `build_runner` commands (`packages/database/` and `lib/`)
- Slightly more setup overhead at the start

**What we rejected:**
- Putting Drift directly in `lib/data/` — no compiler enforcement of layer boundaries

---

## ADR-003: Offline-only with sync-ready architecture

**Date:** 2026-06

**Decision:** All data is stored locally in Drift (SQLite). There is no backend, no API calls, no authentication.

**Context:** MoneyWise v1 is personal and fully local. Cloud sync is a future consideration.

**Rationale:**
- Simplest possible data layer — no network error handling, no auth, no conflict resolution
- Fast and works offline by nature
- AMD currency, personal use — no multi-device need in v1

**Sync-readiness requirements (must not be violated):**
- Domain entities have `createdAt` and `updatedAt` timestamps on all mutable records — needed for sync conflict resolution later
- Entity IDs are database-assigned integers in SQLite — will need to be migrated to UUIDs or server-assigned IDs when sync is added
- Services emit EventBus events for all mutations — a future sync layer subscribes to these events instead of polling
- Repository layer is the only place that knows about the database — swapping to a remote-backed repository is a clean cut

**What this means for implementation:**
- Do not add `networkImage`, `http`, `dio`, or any network package
- Do not add `firebase_*` or similar — these decisions are deferred
- Keep repositories thin and stateless — they map data, not coordinate

---

## ADR-004: Freezed for all domain models and events

**Date:** 2026-06

**Decision:** Every domain entity, *Row model, event type, and sealed union uses `freezed`.

**Context:** Options for immutable models in Dart:
- `const` constructors with `copyWith` — manual
- `equatable` — equality only, still manual
- `freezed` — generates `copyWith`, `==`, `hashCode`, `toString`, sealed class support

**Rationale:**
- `NavEvent` and `AppEvent` are sealed unions — `freezed` + `sealed` is the cleanest Dart pattern for exhaustive switching
- `copyWith` is needed in stores when updating a single field of a domain model (e.g. updating an expense's label)
- Consistent: one annotation covers all model types
- Works well with `json_serializable` when sync is eventually added

**Trade-offs accepted:**
- Another codegen step
- `*.freezed.dart` files committed to source control

**What we rejected:**
- `equatable` alone — no `copyWith`, more boilerplate
- Manual `const` constructors — error-prone `==` implementation

---

## ADR-005: flutter_hooks instead of StatefulWidget

**Date:** 2026-06

**Decision:** All widgets in `lib/` use `HookWidget`. `StatefulWidget` is banned.

**Context:** Flutter's `StatefulWidget` is verbose and scatters lifecycle logic. `flutter_hooks` provides composable lifecycle hooks.

**Rationale:**
- `Provider(create:, dispose:)` in the page handles store creation and disposal — no manual lifecycle hooks needed in the page itself
- `useEffect` in the private `_FeatureView` handles subscriptions (navigation, errors) — clean and co-located with the subscription
- `HookWidget` is a drop-in replacement — same performance characteristics
- Avoids the pattern of `StatefulWidget` for "just one subscription" which encourages putting logic in widgets

**The rule:**
- `StatelessWidget` only in `packages/design_system/` (no lifecycle needed)
- `HookWidget` everywhere in `lib/`
- `StatefulWidget` nowhere

**What we rejected:**
- `StatefulWidget` — verbose, mixes lifecycle and UI
- `ConsumerWidget` (Riverpod) — rejected with Riverpod itself

---

## ADR-006: GitHub Actions + fastlane match for TestFlight distribution

**Date:** 2026-07

**Decision:** Ship to TestFlight via a macOS GitHub Actions runner (`.github/workflows/testflight.yml`)
running `bundle exec fastlane beta` (`ios/fastlane/Fastfile`), with code signing handled by
`fastlane match` (App Store profile type, certs stored in a separate private git repo).

**Context:** Three realistic options: GitHub Actions + fastlane, Codemagic (Flutter-native CI
with built-in TestFlight publishing), or fully manual Xcode Archive → Upload.

**Rationale:**
- Keeps CI config in this repo, no third-party CI account/UI to maintain
- `match` avoids re-generating certificates/profiles by hand on every machine or CI run
- `latest_testflight_build_number + 1` auto-increments the build number — `pubspec.yaml`'s
  `version:` still owns the human-facing app version
- Bundle ID changed from the template placeholder `com.example.moneyWise` to `com.moneywise.app`
  (registered in both the Xcode project and `fastlane/Appfile`/`ExportOptions.plist`)

**Trade-offs accepted:**
- Requires a one-time manual setup outside this repo: Apple Developer Program enrollment,
  App Store Connect app record, App Store Connect API key, and a `match` certs repo — see
  `ios/fastlane/README.md` for the exact checklist and required GitHub secrets
- GitHub-hosted macOS runners are slower/more limited than a dedicated mobile CI

**What we rejected:**
- Codemagic — less config in-repo, but adds a third-party CI dependency for a solo project
- Manual Xcode Archive/Upload — no repeatability, error-prone for repeated test builds
