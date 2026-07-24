# MoneyWise — Claude Entry Point

**Read this file first. Then check `.claude/progress/active.md` before writing any code.**

---

## App

**MoneyWise** — fully offline personal finance Flutter app. AMD currency by default. No backend. Architecture must not resist a future sync layer.

### Tech stack

| Concern | Package |
|---|---|
| State management | `mobx` + `flutter_mobx` |
| Cross-service reactivity | `rxdart` |
| Dependency injection | `get_it` + `injectable` |
| Local database | `drift` (in `packages/database/` only) |
| Lightweight preferences | `shared_preferences` |
| Navigation | `auto_route` |
| Widget lifecycle | `flutter_hooks` |
| Immutable models | `freezed` |
| Provider bridge | `provider` |

### Design source

- **Live interactive prototype:** `.claude/ui/previews/home.html` (open in browser)
- **Wireframe board:** `.claude/ui/previews/index.html`
- **Design tokens (Flutter):** `.claude/ui/design_system.md`
- **Screen specs:** `.claude/ui/screens/`

### Navigation

3-tab bottom nav — **Home · Expenses · Analytics**.  
Labels managed via inline creation (expense form) and Settings (no dedicated tab).  
Month selector present on Home, Expenses, and Analytics.

### Currency

AMD by default. All display goes through `CurrencyFormatter`:

```dart
// lib/core/utils/currency_formatter.dart
class CurrencyFormatter {
  static String format(int amount, {String currency = 'AMD'}) =>
      '${NumberFormat('#,###').format(amount)} $currency';

  static String formatCompact(int amount, {String currency = 'AMD'}) {
    if (amount >= 1000000) return '${(amount / 1000000).toStringAsFixed(1)}M $currency';
    if (amount >= 1000)    return '${(amount / 1000).toStringAsFixed(0)}K $currency';
    return '$amount $currency';
  }
}
```

**Never call `NumberFormat` or format numbers directly in a widget.** Always go through `CurrencyFormatter`.

---

## Before implementing any screen

1. Read `.claude/ui/design_system.md` — every color, type style, radius, shadow, and animation value
2. Read `.claude/ui/screens/<screen>.md` — widget tree, component list, state table, store shape
3. Open `.claude/ui/previews/home.html` in a browser to see the live interactive reference (Home screen)
4. Check `.claude/progress/active.md` — what's in progress, what's next

---

## Feature implementation checklist

Build order: **Labels → Expenses → Income → Dashboard → Analytics → Settings → Onboarding**

| Feature | Freezed models | Drift table+DAO | Repository | MobX store | Screen + widgets | Unit tests | DI registered |
|---|---|---|---|---|---|---|---|
| Labels | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Expenses | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Income | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Dashboard | — | — | — | ☐ | ☐ | ☐ | ☐ |
| Analytics | — | — | — | ☐ | ☐ | ☐ | ☐ |
| Settings | — | — | — | ☐ | ☐ | ☐ | ☐ |
| Onboarding | — | — | — | ☐ | ☐ | — | ☐ |

Update the checklist after completing each layer.

---

## Design rules

### Colors
- **Never hardcode colors.** Always use `AppColors.x` from `lib/core/theme/app_colors.dart`
- **`AppColors.success` / `successBg` / `successBd` are semantic.** Use them only when displaying positive savings. Never use green for decoration, branding, or highlights unrelated to savings.
- **Label colors (`lHousing`, `lFood`, etc.) are data colors.** Show them on swatches (9×38px), filter chip dots (9×9px), and chart segments. Never use as large background fills.

### Typography
- **Never use `Text()` without a named style** from `AppTextStyles`
- **All amount and numeric `Text` widgets must use a style that includes `FontFeature.tabularFigures()`** — this prevents layout shift as numbers animate or change. Every `amountX` style in `AppTextStyles` already includes it.
- Currency suffix on amount displays: render separately at `fontSize * 0.62`, `FontWeight.w600`, `AppColors.muted`, `margin-left: 3px`

### Layout
- **Never use arbitrary spacing values.** All padding and gaps must come from `AppSpacing`
- **Never use `StatefulWidget` anywhere in `lib/`.** Use `HookWidget`
- **Never use `StatelessWidget` in `lib/`.** `StatelessWidget` is allowed only in `packages/design_system/`
- **Never build a large page as one `build()` method with one page-wide `Observer`.** Split each section into its own widget in `feature/presentation/widgets/` — each reads its store via `context.read<Store>()` and wraps only itself in `Observer`. The page's `build()` is page structure only (see `CLAUDE.md` → "Page Composition & Observer Scoping" for the full pattern and example)
- **Never use `SingleChildScrollView` for a scrollable feature page.** Use `CustomScrollView` + slivers (`SliverPadding`/`SliverToBoxAdapter`/`SliverList`) — it avoids building/keeping alive off-screen content

### FAB
- **Home tab:** circular (54×54px, icon only)
- **Other screens (Add Expense, Expense List):** extended (icon + "Add Expense" label), same gradient

### Animations
- Always check `MediaQuery.of(context).disableAnimations` before starting count-up, stagger, or fill animations
- Savings count-up: 900ms, `AppAnim.ease`, on first render only
- Income row removal: 340ms height collapse, 240ms opacity fade — use `AnimatedSize` + `AnimatedOpacity`
- Goal bar fill: 1000ms `AppAnim.ease` on first render
- Load stagger: 7 elements, delays from `AppAnim.riseDelays`

### Stores
- Stores never import DAOs or Repositories
- Stores never hold `BuildContext`
- **Navigation and modals: stores inject `AppNavigator` (`lib/config/router/app_navigator.dart`, `@singleton`) directly and call small single-purpose methods on it** — `push`, `showModal`, `pop`, `selectShellTab`, `showSuccessToast`/`showErrorToast`. `AppNavigator` resolves its own `BuildContext` internally (root navigator key, or a `TabsRouter` registered by `AppBottomNav` for shell-tab switches) — it never leaks into the store. This replaces the old `PublishSubject<NavEvent>` + page-`useEffect` pattern for new/refactored stores; see `CLAUDE.md` → "Navigation Pattern" for the full example
- Error toasts still go through the store's own `PublishSubject<String> errors$`, listened to by the page — unrelated to `AppNavigator`
- All mutations are optimistic: snapshot → apply → persist → rollback on failure + emit `errors$`
- `BehaviorSubject` lives in Services only, never in Stores

---

## File pointers

| What | Where |
|---|---|
| Design tokens (colors, type, spacing, shadows, animation) | `.claude/ui/design_system.md` |
| Home screen spec (full widget tree + JS behavior) | `.claude/ui/screens/home.md` |
| Expenses screen spec | `.claude/ui/screens/expenses.md` |
| Analytics screen spec | `.claude/ui/screens/analytics.md` |
| All screens overview | `.claude/ui/screens/all_screens.md` |
| Live prototype | `.claude/ui/previews/home.html` |
| Wireframe board | `.claude/ui/previews/index.html` |
| Layer architecture | `.claude/architecture/overview.md` |
| MobX + RxDart patterns | `.claude/architecture/state_management.md` |
| Drift + DAO patterns | `.claude/architecture/database.md` |
| DI (get_it + injectable) | `.claude/architecture/di.md` |
| Navigation (auto_route) | `.claude/architecture/navigation.md` |
| Dart style + naming | `.claude/conventions/dart_style.md` |
| Testing strategy | `.claude/conventions/testing.md` |
| Git conventions | `.claude/conventions/git.md` |
| Current session progress | `.claude/progress/active.md` |
| Architecture decisions | `.claude/progress/decisions.md` |
| Feature specs | `.claude/features/` |
