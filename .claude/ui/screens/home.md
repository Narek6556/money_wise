# Screen: Home

Live reference: `.claude/ui/previews/home.html` (open in browser — fully interactive).

---

## Widget Tree

```
Scaffold(
  backgroundColor: AppColors.bg,
  body: Stack(
    children: [
      SafeArea(
        child: Column(
          children: [
            _MonthSelectorHeader,        // fixed, not scrollable
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(18, 6, 18, 150),
                child: Column(
                  children: [
                    _MonthSelectorHeader,      // (see note below)
                    _SummaryPairRow,           // Expected Income | Total Expenses
                    _ActualIncomeCard,
                    _SavingsHeroCard,
                    _SectionHeader,            // "Recent expenses" + "See all →"
                    _LabelFilterChips,
                    _ExpenseList,              // or _EmptyExpenseState
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      Positioned(right: 20, bottom: 96, child: _AppFAB),
      Positioned(left: 0, right: 0, bottom: 0, child: _AppBottomNav),
    ],
  ),
)
```

> **Note:** Month selector sits inside the scroll in the prototype (inside `.head`). Keep it inside the scroll area so it behaves as a natural page header that scrolls away. If design requires it to be sticky, wrap in a `SliverPersistentHeader`.

---

## Component List

### `MonthSelector`

```dart
// Widget: HookWidget
// Location: lib/shared/widgets/month_selector.dart
MonthSelector(
  label: 'June 2026',           // formatted from store.selectedMonth
  onPrevious: store.prevMonth,
  onNext: store.nextMonth,
)
```

| Property | Token |
|---|---|
| Label style | `AppTextStyles.monthLabel` (27px/w600, ls -0.54) |
| Chevron button size | 30–36×30–36px, `AppRadius.sm` (8px) |
| Chevron button border | `AppColors.border2` |
| Chevron button bg | `AppColors.surface` |
| Chevron button color | `AppColors.muted` |
| Press scale | `0.9` for 180ms `AppAnim.ease` |
| Layout | Row, centered, gap 4px |

---

### `MiniSummaryCard`

```dart
// Widget: StatelessWidget (design_system package)
// Used twice in a 2-column Row with gap 11
MiniSummaryCard(
  eyebrow: 'Expected income',    // ALL CAPS via TextStyle
  amount: 700000,
  currencySuffix: 'AMD',
)
```

| Property | Token |
|---|---|
| Card bg | `AppColors.surface` |
| Card border | `AppColors.border` |
| Card radius | `AppRadius.card` (20) |
| Card shadow | `AppShadows.card` |
| Card padding | `EdgeInsets.fromLTRB(15, 14, 15, 14)` |
| Eyebrow style | `AppTextStyles.eyebrow`, color `AppColors.faint` |
| Eyebrow bottom margin | 9px |
| Amount style | `AppTextStyles.amountMini` |
| Currency suffix | 0.62 × parent fontSize, w600, `AppColors.muted`, ml 3px |

---

### `IncomeCard`

```dart
// Widget: HookWidget (consumes HomeStore via context.read)
// Location: lib/features/dashboard/presentation/widgets/income_card.dart
IncomeCard(
  entries: store.incomeEntries,        // ObservableList<IncomeEntry>
  total: store.actualIncomeTotal,      // int
  onRemove: store.removeIncomeEntry,
  onAddTap: store.onAddIncomeTap,
)
```

| Property | Token |
|---|---|
| Card padding | `EdgeInsets.fromLTRB(15, 15, 15, 7)` |
| Header row | eyebrow left + amount right, baseline-aligned |
| Eyebrow | `AppTextStyles.eyebrow`, `AppColors.faint` |
| Total amount | `AppTextStyles.amountInline` |
| Divider between entries | `AppColors.border`, 1px |
| Entry row padding | `EdgeInsets.symmetric(vertical: 11)` |
| Row gap | 11px |
| Bottom | `AddIncomeRow` separated by border |

---

### `IncomeEntryRow`

```dart
IncomeEntryRow(
  entry: entry,                  // IncomeEntry
  onRemove: () => store.removeIncomeEntry(entry.id),
)
```

| Property | Token |
|---|---|
| Name style | `AppTextStyles.incomeEntryName`, `AppColors.fgSoft` |
| Amount style | `AppTextStyles.amountEntry` |
| Remove button size | 26×26px, circular |
| Remove button border | `AppColors.border2` |
| Remove button bg | `AppColors.surface` |
| Remove button icon | minus `−`, 13px, `AppColors.muted` |
| Remove hover (desktop) | border `AppColors.lHealth`, icon `AppColors.lHealth` |
| Remove press scale | 0.88, 180ms |
| **Remove animation** | height collapse 340ms, opacity fade 240ms (see Behavior) |

---

### `AddIncomeRow`

```dart
// Full-width button at bottom of IncomeCard
AddIncomeRow(onTap: store.onAddIncomeTap)
```

| Property | Token |
|---|---|
| Top border | `AppColors.border`, 1px |
| Padding | `EdgeInsets.symmetric(vertical: 13)` |
| Plus icon | 18×18px rounded square, 1.5px border, cross inside |
| Icon color | `AppColors.accent` |
| Label | `AppTextStyles.addIncomeLabel`, `AppColors.accent` |
| Gap | 9px |
| Press opacity | 0.6 |

---

### `SavingsCard`

```dart
SavingsCard(
  savings: store.savings,             // int
  savingsRate: store.savingsRate,     // double (0.0–1.0)
  status: store.savingsStatus,        // SavingsStatus enum
  goalAmount: store.savingsGoal,      // int?
  goalProgress: store.goalProgress,   // double (0.0–1.0+)
  isAnimated: store.isFirstRender,    // bool — triggers count-up once
)
```

| Property | Token |
|---|---|
| Card bg | Linear gradient 180°: `AppColors.successBg` → `AppColors.surface` at 78% |
| Card border | `AppColors.successBd` |
| Card radius | `AppRadius.card` (20) |
| Card padding | `AppSpacing.cardPaddingSavings` |
| Eyebrow | `AppTextStyles.eyebrow`, `AppColors.faint` |
| Trend badge bg | `Color(0xFFEBF9F0)` (oklch 94% 0.05 158) |
| Trend badge color | `AppColors.success` |
| Trend badge height | 25px, radius 13px, `FontSize 12/w600` |
| Savings amount | `AppTextStyles.amountHero`, `AppColors.fg` |
| Amount top margin | 9px, bottom 3px |
| Status line | `AppTextStyles.savingsStatus`, `AppColors.success` |
| Goal section | `GoalProgressBar`, separated by `AppColors.successBd` divider |

**Savings semantic colors** (applied to card bg gradient start + border):
- Positive savings → `successBg` + `successBd` (default/shown state)
- Zero savings → `AppColors.surface2` + `AppColors.border`
- Negative savings → light red bg + light red border (define `errorBg`/`errorBd` analogously)

---

### `GoalProgressBar`

```dart
GoalProgressBar(
  goalAmount: 300000,
  progress: 0.70,          // savings / goal, clamped 0.0 to 1.0 for display
  animate: true,
)
```

| Property | Token |
|---|---|
| Hidden when | `goalAmount == null` — renders `SizedBox.shrink()` |
| Top padding | 15px, top border `AppColors.successBd` |
| Label style | `AppTextStyles.goalLabel`, `AppColors.muted` |
| Bold goal amount | w600, `AppColors.fgSoft` |
| Pct text | `AppTextStyles.goalPct`, `AppColors.accent` |
| Track height | 7px, radius 4px, bg `Color(0xFFEBEBF0)` (oklch 92% 0.01 260) |
| Fill gradient | `AppColors.accent` → `AppColors.accent2`, horizontal |
| Fill animation | width 0 → target%, 1000ms `AppAnim.ease` |

---

### `SectionHeader`

```dart
SectionHeader(
  title: 'Recent expenses',
  actionLabel: 'See all',
  onAction: store.onSeeAllTap,
)
```

| Property | Token |
|---|---|
| Title style | `AppTextStyles.sectionTitle` |
| "See all" style | `AppTextStyles.seeAllLink`, `AppColors.muted` |
| Arrow icon | chevron-right, 13×13px |
| Margin | `EdgeInsets.fromLTRB(2, 4, 2, 11)` |

---

### `LabelFilterChips`

```dart
LabelFilterChips(
  labels: store.availableLabels,         // ObservableList<Label>
  activeFilter: store.activeFilter,      // String? (null = 'all')
  onFilterChanged: store.setFilter,
)
```

Layout: `SingleChildScrollView(scrollDirection: Axis.horizontal)` with `Row` of chips. No scroll indicator.

| Property | Token |
|---|---|
| Chip height | 34px |
| Chip padding | `EdgeInsets.symmetric(horizontal: 14)` |
| Chip border | `AppColors.border2` |
| Chip border radius | `AppRadius.chipBr` (17px) |
| Chip bg (inactive) | `AppColors.surface` |
| Chip text (inactive) | `AppTextStyles.chipLabel`, `AppColors.fgSoft` |
| Chip bg (active) | `AppColors.fg` |
| Chip text (active) | `AppTextStyles.chipLabel`, `Colors.white` |
| Color dot | 9×9px circle, `label.color` |
| Dot gap | 7px |
| Chip gap | 8px |
| Press scale | 0.95, `AppAnim.ease` |
| Row padding | `EdgeInsets.only(bottom: 14)` |

---

### `ExpenseListItem`

```dart
ExpenseListItem(
  expense: expense,
  label: label,
  onTap: () => store.onExpenseTapped(expense.id),
)
```

| Property | Token |
|---|---|
| Row padding | `EdgeInsets.symmetric(vertical: 13, horizontal: 4)` |
| Bottom border | `AppColors.border`, 1px (hidden on last item) |
| Row border radius | 10px (for hover bg) |
| Color swatch | 9×38px, radius 5px, `label.color` |
| Swatch gap | 13px |
| Description | `AppTextStyles.expenseDesc`, overflow ellipsis |
| Meta ("Food · Jun 28") | `AppTextStyles.expenseMeta`, `AppColors.muted`, top 3px |
| Amount | `AppTextStyles.amountExpense` |
| Hover bg | `AppColors.surface2` |

---

### `AppFAB`

```dart
AppFAB(onTap: store.onAddExpenseTap)
```

In `home.html` the FAB is circular (icon only). On Home tab it is always circular.

| Property | Token |
|---|---|
| Size | 54×54px (or 52px height with padding 0) |
| Border radius | `AppRadius.fab` = 26px |
| Background | Linear gradient 160°: `AppColors.accent` → `AppColors.accent2` |
| Icon | `+` cross, 18×18px, white, stroke 2.4 |
| Shadow | `AppShadows.fab` |
| Press transform | scale 0.95, translateY 1px, 180ms `AppAnim.ease` |
| Position | `Positioned(right: 20, bottom: 96)` — sits above tab bar |

---

### `AppBottomNav`

```dart
AppBottomNav(activeIndex: 0, onTabChanged: store.onTabChanged)
```

| Property | Token |
|---|---|
| Height | 84px |
| Padding | `EdgeInsets.fromLTRB(30, 9, 30, 0)` |
| Background | `Color(0xD0FAFAFD)` — `AppColors.surface` at ~82% opacity |
| Backdrop blur | `ImageFilter.blur(sigmaX: 18, sigmaY: 18)` |
| Top border | `AppColors.border`, 1px |
| Tab icon size | 23×23px |
| Tab label style | `AppTextStyles.tabLabel` |
| Inactive color | `AppColors.faint` |
| Active color | `AppColors.fg` |
| Home indicator | 128×5px pill, `AppColors.fg` at 85% opacity, centered, bottom 9px |

---

## State & Behavior (from JS)

### Savings calculation
```
savings = max(0, actualIncomeTotal − totalExpenses)
```
`totalExpenses` is a constant in the prototype (510,000). In the app it comes from `ExpenseService`. Savings recomputes on every income entry removal.

### Income entry removal animation
```
1. Snapshot current row height: row.style.height = row.offsetHeight + 'px'
2. Next frame: add class .removing → height: 0, opacity: 0, padding: 0 (340ms ease / 240ms fade)
3. After 340ms: remove element from DOM; call recompute()
```
Flutter equivalent:
```dart
// In HomeStore:
@action
Future<void> removeIncomeEntry(int id) async {
  // 1. Mark as removing (triggers AnimatedSize + FadeTransition)
  _removingEntryId = id;
  // 2. Wait for animation
  await Future.delayed(AppAnim.incomeRowRemove);
  // 3. Remove and recompute
  final previous = ObservableList.of(_incomeEntries);
  _incomeEntries = ObservableList.of(_incomeEntries.where((e) => e.id != id));
  try { await _service.removeEntry(id); }
  catch (_) { _incomeEntries = previous; _errors.add('Failed to remove entry.'); }
}
```
Use `AnimatedSize` wrapping the row + `AnimatedOpacity` for the fade.

### Label chip filter (single-select, toggle-to-reset)
```
active = 'all' (initial)
onChipTap(f):
  if (f == active && f != 'all') → active = 'all'   // tap active chip → reset
  else → active = f
refilter: show only expenses where expense.labelId == active, or all if active == 'all'
show empty state if shown count == 0
```
Store:
```dart
@readonly String? _activeFilter; // null = 'all'

@computed
List<Expense> get filteredExpenses => _activeFilter == null
    ? _recentExpenses.toList()
    : _recentExpenses.where((e) => e.labelId == _activeFilter).toList();

@action
void setFilter(String? labelId) {
  _activeFilter = (_activeFilter == labelId && labelId != null) ? null : labelId;
}
```

### Month selector
```
prevMonth: month -= 1 (wraps Dec → Nov, rolls year if needed)
nextMonth: month += 1 (wraps Dec → Jan, rolls year)
No upper bound limit in prototype; app should block future months.
```

### Savings count-up animation
```
On first render: animates from 0 to savings over 900ms
Easing: cubic-bezier(.22,.61,.36,1) — AppAnim.ease
Formula: value(t) = savings × (1 - (1-k)³) where k = elapsed/900
After: display final value
On recompute (income entry removed): update immediately, no count-up
```
Flutter: use `TweenAnimationBuilder<double>` on first mount (watch `isFirstRender` bool in store, set false after first render).

### Goal progress bar animation
```
On load: fill width animates from 0 to (savings/goal)*100% over 1000ms AppAnim.ease
```
Flutter: `TweenAnimationBuilder<double>` driving a `FractionallySizedBox`.

### Rise / stagger load animation
```
All sections start at opacity:0, translateY:14px
Each rises to opacity:1, translateY:0 over 600ms AppAnim.ease
Staggered delays: 20ms, 80ms, 140ms, 200ms, 260ms, 300ms, 340ms
Disabled when prefers-reduced-motion: true
```
Flutter: `FadeTransition` + `SlideTransition` with `AnimationController`, or a simple `AnimatedOpacity` + `AnimatedSlide`.

---

## MobX Store (`HomeStore`)

```dart
@injectable
class HomeStore = _HomeStore with _$HomeStore;

abstract class _HomeStore with Store {
  // ---- Observables ----
  @readonly String _selectedMonth = currentMonthKey(); // 'YYYY-MM'
  @readonly ObservableList<IncomeEntry> _incomeEntries = ObservableList();
  @readonly int _expectedIncome = 0;
  @readonly int _totalExpenses = 0;
  @readonly int? _savingsGoal;
  @readonly ObservableList<Expense> _recentExpenses = ObservableList();
  @readonly ObservableList<Label> _availableLabels = ObservableList();
  @readonly String? _activeFilter;        // null = 'all'
  @readonly bool _isLoading = true;
  @readonly bool _isFirstRender = true;   // drives count-up animation
  @readonly int? _removingEntryId;        // drives remove animation

  // ---- Computed ----
  @computed int get actualIncomeTotal => _incomeEntries.fold(0, (s, e) => s + e.amount);
  @computed int get savings => max(0, actualIncomeTotal - _totalExpenses);
  @computed double get savingsRate => actualIncomeTotal > 0 ? savings / actualIncomeTotal : 0;
  @computed double? get goalProgress => _savingsGoal != null && _savingsGoal! > 0
      ? savings / _savingsGoal! : null;
  @computed SavingsStatus get savingsStatus => savings > 0
      ? SavingsStatus.positive : savings < 0 ? SavingsStatus.negative : SavingsStatus.zero;
  @computed List<Expense> get filteredExpenses => _activeFilter == null
      ? _recentExpenses.toList()
      : _recentExpenses.where((e) => e.labelId.toString() == _activeFilter).toList();
  @computed bool get showEmptyExpenses => !_isLoading && filteredExpenses.isEmpty;

  // ---- Actions ----
  @action void setFilter(String? labelId) { ... }
  @action void nextMonth() { ... }
  @action void prevMonth() { ... }
  @action Future<void> removeIncomeEntry(int id) async { ... } // optimistic + animation
  @action void markFirstRenderDone() => _isFirstRender = false;

  // ---- Side-effect streams ----
  final PublishSubject<NavEvent> _navigation = PublishSubject();
  Stream<NavEvent> get navigation$ => _navigation.stream;
  final PublishSubject<String> _errors = PublishSubject();
  Stream<String> get errors$ => _errors.stream;
}
```

---

## States Table

| State | What renders |
|---|---|
| **Loading** | Shimmer skeleton on all cards + expense rows; FAB visible; chips row hidden |
| **Empty — no income set** | Mini cards show 0; `IncomeCard` shows "Add income entry" only; `SavingsCard` shows 0 + "Add expected income" prompt; expense list shows empty state |
| **Empty — income set, no expenses** | Mini cards populated; `SavingsCard` shows full expected savings; expense list shows `EmptyState("No expenses added yet.", CTA: "Add Expense")` |
| **Filter active, 0 matches** | Expense list hidden, `EmptyState("No expenses for this label yet.")` shown inline below chips |
| **Populated** | All sections rendered; last 10–15 expenses shown; "See all →" visible |
