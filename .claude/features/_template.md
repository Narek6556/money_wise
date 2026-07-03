# Feature: [FeatureName]

<!-- Copy this file and fill it out before implementing a new feature. -->
<!-- The goal is to have Claude read this before writing any code for the feature. -->

---

## Goal

What problem does this feature solve? One paragraph, user-facing language.

---

## Affected screens

List each screen that is new or changes:
- `NewPage` — describe what it does
- `ExistingPage` — describe what changes

---

## Domain rules

The business logic rules that must hold true at all times:

- Rule 1: e.g. "An expense must always have a label — null label is not allowed"
- Rule 2: e.g. "Deleting a label with expenses requires reassignment, not cascade delete"
- Rule 3: ...

---

## Edge cases

Known situations that need special handling:

- What happens when the user deletes the only income entry?
- What happens if the amount field is 0?
- What if the selected month has no data at all?

---

## Data layer changes

### New Drift tables (if any)

```dart
// Table definition
class NewTable extends Table { ... }
```

- Run build_runner in `packages/database/` after adding tables
- Update `schemaVersion` in `AppDatabase` if modifying existing tables
- Add migration step in `onUpgrade`

### New or changed *Row models

```dart
@freezed
class NewRow with _$NewRow { ... }
```

### New or changed domain entities

```dart
@freezed
class NewEntity with _$NewEntity { ... }
```

---

## Service changes

### New service OR changes to existing service

Method signatures:
```dart
Stream<List<Entity>> items$(String month);
Future<void> add(/* params */);
Future<void> update(int id, /* params */);
Future<void> delete(int id);
```

### EventBus events emitted

```dart
AppEvent.thingAdded(Thing thing)
AppEvent.thingDeleted(int id)
```

---

## Store changes

### New store OR changes to existing store

Key observables:
```dart
@readonly ObservableList<Entity> _items = ObservableList();
@readonly bool _isLoading = false;
@computed SomeType get derived => ...;
```

Key actions:
```dart
Future<void> add(/* params */) async { /* optimistic */ }
Future<void> delete(int id) async { /* optimistic with rollback */ }
```

Navigation events emitted:
```dart
NavEvent.pop()
NavEvent.openDetail(int id)
```

---

## Acceptance criteria

Definition of done. Each line must be verifiable:

- [ ] User can [action] and [result] happens
- [ ] If [edge case], [expected behavior] is shown
- [ ] Optimistic update: [action] reflects immediately, rolls back on error with toast
- [ ] Store tests: [what is covered]
- [ ] Repository tests: [what is covered]

---

## Build runner

After implementing:
```bash
# If Drift tables/DAOs changed:
cd packages/database && dart run build_runner build --delete-conflicting-outputs

# If Freezed models, MobX stores, or @RoutePage changed:
flutter pub run build_runner build --delete-conflicting-outputs
```
