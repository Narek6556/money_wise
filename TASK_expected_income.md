# TASK: Implement Expected Income Field

**Feature area:** Income / Dashboard  
**Priority:** High — blocks Savings calculation on Dashboard  
**Labels:** `feature`, `income`, `dashboard`, `data-layer`

---

## Summary

Implement the Expected Income field for a selected month. This includes persisting the value to the local database, surfacing it on the Dashboard as a `MiniSummaryCard`, and providing a bottom-sheet modal for the user to set or update the value inline.

---

## Background

`IncomeService` currently returns a hardcoded mock value of 700,000 AMD. The `MonthlyIncome` Drift table and Freezed model already exist in `packages/database/`. The domain model (`MonthlyIncome`) exists in `shared/domain/models/`. Expected Income is the single required value per month that unlocks savings estimation on the Dashboard.

---

## Acceptance Criteria

- [ ] Expected income is persisted per calendar month in the `monthly_income` Drift table
- [ ] If no row exists for the selected month, expected income defaults to 0 (not mocked)
- [ ] Tapping the Expected Income card on the Dashboard opens a bottom-sheet modal to set or update the value
- [ ] After saving, the Dashboard card updates immediately (optimistic update)
- [ ] If save fails, the card rolls back to its previous value and shows an error toast at the top
- [ ] The modal dismisses on save and on explicit cancel (tap outside or X button)
- [ ] Amount input accepts integers only, launches numeric keyboard on open, and displays the current value pre-filled
- [ ] Savings on the Dashboard recalculates automatically when expected income changes (estimated savings = expected income − total expenses, used when no actual income entries exist)
- [ ] Month selector on the Dashboard correctly loads the expected income for each month

---

## UI Design — Dashboard Card

The Expected Income card is the **left card** in the `_SummaryPairRow` (2-column row at the top of the Dashboard scroll area, gap 11px, equal width).

### `MiniSummaryCard` — Expected Income

```
┌──────────────────────────────┐
│ EXPECTED INCOME              │
│                              │
│ 700,000 AMD                  │
└──────────────────────────────┘
```

| Property | Token / Value |
|---|---|
| Background | `AppColors.surface` |
| Border | 1px `AppColors.border` |
| Border radius | `AppRadius.card` (20px) |
| Shadow | `AppShadows.card` |
| Padding | `EdgeInsets.fromLTRB(15, 14, 15, 14)` |
| Eyebrow text | `"EXPECTED INCOME"` — `AppTextStyles.eyebrow`, `AppColors.faint` |
| Eyebrow bottom margin | 9px |
| Amount style | `AppTextStyles.amountMini` (21px / w600 / ls -0.42) |
| Currency suffix | `fontSize * 0.62`, w600, `AppColors.muted`, left margin 3px |
| Zero state | Show `"0 AMD"` — do not hide or show a placeholder |

**Tap target:** the entire card is tappable (opens the edit modal).

**Location:** `packages/design_system/lib/src/widgets/mini_summary_card.dart`  
Widget type: `StatelessWidget` (design_system package — pure display, no store access).

Params:
```dart
MiniSummaryCard({
  required String eyebrow,   // "EXPECTED INCOME"
  required int amount,
  required String currency,  // "AMD"
  VoidCallback? onTap,       // null → not tappable
})
```

---

## UI Design — Edit Modal (Bottom Sheet)

Live reference: `.claude/ui/previews/expected-income-sheet.html`

Tapping the Expected Income card opens a **modal bottom sheet** with two fields: an "Applies to" month selector and the Expected Income amount. The iOS numeric keyboard sits below the sheet.

### Visual layout

```
┌────────────────────────────────────────────┐
│           ━━━━  (drag handle)              │
│                                            │
│  Expected income                    ✕     │  ← header + close button
│                                            │
│  APPLIES TO                                │
│  ┌──────────────────────────────────────┐  │
│  │ 📅  June 2026              〈  〉   │  │  ← month selector field
│  └──────────────────────────────────────┘  │
│                                            │
│  EXPECTED INCOME                           │
│  ┌──────────────────────────────────────┐  │
│  │  700,000|                    AMD     │  │  ← amount input (focused)
│  └──────────────────────────────────────┘  │
│                                            │
│  ┌──────────────────────────────────────┐  │
│  │               Save                   │  │  ← primary CTA
│  └──────────────────────────────────────┘  │
└────────────────────────────────────────────┘
  [ 1 ][ 2 ][ 3 ]
  [ 4 ][ 5 ][ 6 ]   ← iOS numeric keyboard
  [ 7 ][ 8 ][ 9 ]
  [   ][ 0 ][ ⌫ ]
```

### Sheet container

| Property | Value |
|---|---|
| Background | `AppColors.surface` (#FFFFFF) |
| Border radius (top corners only) | `AppRadius.sheetBr` (20px) |
| Padding | `EdgeInsets.fromLTRB(20, 8, 20, 24)` |
| Shadow | `0 -18px 44px -20px rgba(14,18,24,.30)` (upward) |
| `isScrollControlled` | `true` — resizes with keyboard |
| `useSafeArea` | `true` |
| Slide-in animation | `translateY(100%)` → `translateY(0)`, 420ms `AppAnim.ease`, 80ms delay |

### Drag handle

| Property | Value |
|---|---|
| Width | 36px |
| Height | 5px |
| Border radius | 2.5px |
| Color | `AppColors.border2` (#D8D8E0) |
| Margin | top 8px, bottom 20px, centered |

### Header row

| Element | Style |
|---|---|
| Title `"Expected income"` | 17px / w600 / ls -0.01em, `AppColors.fg` |
| Close button | 30×30px circle, bg `AppColors.bg`, icon `AppColors.muted`, X 14×14px |
| Close button press | scale 0.9, 160ms |
| Layout | `Row`, `MainAxisAlignment.spaceBetween` |
| Bottom margin | 24px |

> **New token:** `AppTextStyles.sheetTitle` — 17px / w600 / ls -0.17px

### "Applies to" month field

The sheet owns its own month selector — independent of the Dashboard month selector. This lets users set expected income for any month from one place.

| Property | Value |
|---|---|
| Field label | `"APPLIES TO"` — `AppTextStyles.fieldLabel` (10.5px / w600 / ls 0.09em / uppercase), `AppColors.faint`, bottom margin 9px |
| Field height | 56px |
| Field padding | `EdgeInsets.only(left: 16, right: 12)` |
| Background | `AppColors.bg` (#F4F4F9) |
| Border | 1px `AppColors.border`, `AppRadius.md` (15px) |
| Calendar icon | 19×19px, `AppColors.muted` |
| Month text | 15px / w600 / ls -0.075px, `AppColors.fg` |
| Stepper buttons | 32×32px, radius 9px, bg `AppColors.surface`, shadow `0 1px 2px rgba(14,18,24,.06)` |
| Stepper gap | 4px |
| Stepper press | scale 0.88, 140ms |
| Field bottom margin | 24px (gap before next field) |

> **New token:** `AppTextStyles.fieldLabel` — same values as `eyebrow` (10.5px / w600 / ls 0.09em / uppercase). Use `fieldLabel` for input field labels, `eyebrow` for card labels — semantically distinct even if visually identical.

### Amount input field

| Property | Value |
|---|---|
| Field label | `"EXPECTED INCOME"` — `AppTextStyles.fieldLabel`, `AppColors.faint`, bottom margin 9px |
| Field height | 64px |
| Field padding | 16px all sides |
| Background | `AppColors.bg` (#F4F4F9) |
| Border (default) | 1px `AppColors.border`, `AppRadius.md` (15px) |
| Border (focused) | 1.5px `AppColors.accent`, + focus ring `0 0 0 4px rgba(78,108,240,.10)` |
| Border transition | 160ms `AppAnim.ease` |
| Input text style | `AppTextStyles.amountMini` (21px / w600 / ls -0.01em), `AppColors.fg` |
| Empty state text | `AppColors.faint` (shows `"0"`) |
| Caret | 2×24px, `AppColors.accent`, blink 1.1s |
| Currency suffix | `"AMD"` — `AppTextStyles.fieldLabel`, `AppColors.muted`, right-aligned |
| Suffix gap | 10px from amount text |
| Keyboard type | `TextInputType.number` |
| Input formatters | `FilteringTextInputFormatter.digitsOnly` |
| Pre-fill | Current value for the selected month; empty string if 0 |
| Auto-focus | `true` — opens with keyboard immediately |
| Field bottom margin | 24px |

### Save button

| Property | Value |
|---|---|
| Width | full width |
| Height | 52px |
| Border radius | 14px |
| Background (enabled) | `LinearGradient(160°, AppColors.accent → AppColors.accent2)` |
| Shadow (enabled) | `0 10px 24px -10px rgba(58,86,216,.60)` |
| Label | `"Save"` — `AppTextStyles.buttonLabel` (17px / w600 / ls 0.2px), white |
| Background (disabled) | `AppColors.border` (#E8E8EE) |
| Label (disabled) | `AppColors.muted` |
| Shadow (disabled) | none |
| Press transform | scale(0.99) translateY(1px), 160ms `AppAnim.ease` |
| Disabled when | amount == 0 or field is empty |

> **New token:** `AppTextStyles.buttonLabel` — 17px / w600 / ls 0.2px

### Dismiss behaviour

- Tap the ✕ close button → dismiss without saving
- Swipe down → dismiss without saving
- Tap outside the sheet → dismiss without saving
- Tap Save (enabled) → save, then dismiss

---

## UX Behaviour

1. Dashboard card tapped → `showModalBottomSheet` called from `_DashboardView`
2. Sheet opens with amount field auto-focused; numeric keyboard appears
3. Field pre-filled with current expected income (blank if 0)
4. User edits amount → Save enabled only when `amount > 0`
5. User taps Save:
   - **Optimistic:** `DashboardStore` updates `_expectedIncome` immediately → card re-renders
   - Persist: `SetExpectedIncomeUseCase.call(month, amount)` called in background
   - On success: sheet dismisses
   - On failure: `_expectedIncome` rolled back to previous value; sheet stays open; error toast shown at top via `errors$`
6. Savings card recalculates automatically via `@computed` (no additional action needed)

---

## Architecture

### Files to create / modify

#### Data layer (`packages/database/`)
- `src/daos/income_dao.dart` — add `Future<MonthlyIncomeRow?> getForMonth(int year, int month)` and `Future<void> upsertExpectedIncome(int year, int month, int expectedIncome)` (already has table)

#### Feature layer (`lib/features/income/`)
```
income/
├── data/
│   └── income_repository.dart          ← CREATE: maps MonthlyIncomeRow → MonthlyIncomeDto
├── domain/
│   ├── dtos/
│   │   └── monthly_income_dto.dart     ← CREATE: Freezed DTO (id, year, month, expectedIncome, savingsGoal)
│   └── use_cases/
│       ├── get_monthly_income_use_case.dart   ← CREATE: returns Future<MonthlyIncomeDto?>
│       └── set_expected_income_use_case.dart  ← CREATE: upserts expected income for month
```

#### Dashboard store (`lib/features/dashboard/presentation/store/dashboard_store.dart`)
- Replace `IncomeService` injection with `GetMonthlyIncomeUseCase` and `SetExpectedIncomeUseCase`
- Add `setExpectedIncome(int amount)` action (optimistic + rollback)
- Remove mock dependency on `IncomeService.monthlyIncomeFor()`

#### Dashboard screen
- `MiniSummaryCard` (Expected Income side) becomes tappable → calls `store.onExpectedIncomeTap()`
- `DashboardStore` emits `NavEvent.openExpectedIncomeSheet()` via `navigation$`
- `_DashboardView.useEffect` listens and calls `showModalBottomSheet`

#### Widget to create
- `lib/features/income/presentation/widgets/expected_income_sheet.dart`  
  Type: `HookWidget`, reads `DashboardStore` from context, contains `TextField` + Save button

---

## Out of Scope for This Task

- Savings Goal field (separate task)
- Actual Income entries (separate task)
- Monthly Income full-screen page (`MonthlyIncomePage`) — navigated from income area, separate task
- Analytics recalculation — will pick up `expectedIncome` automatically once store is wired
