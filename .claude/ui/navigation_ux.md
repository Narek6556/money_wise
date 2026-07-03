# Navigation UX

## Bottom tab bar

3 tabs. No more, no less in MVP.

| Index | Label | Icon | Route |
|---|---|---|---|
| 0 | Home | `Icons.home_outlined` / filled when active | `DashboardRoute` |
| 1 | Expenses | `Icons.list_outlined` / filled when active | `ExpenseListRoute` |
| 2 | Analytics | `Icons.bar_chart_outlined` / filled when active | `AnalyticsRoute` |

- Uses Material 3 `NavigationBar` (not `BottomNavigationBar`)
- Background: `AppColors.surface` with a subtle top border
- Active indicator: label color circle at 12% opacity behind the icon
- Tab switching preserves each tab's scroll position — auto_route handles this via `AutoTabsRouter`

**Labels and Settings are not tabs.** Labels accessible from expense form (inline create) and from Settings. Settings accessible via an icon button in the Dashboard or Expenses app bar.

---

## Modal bottom sheets

Used for: Label Picker, confirmations, month selector (if implemented as sheet).

```dart
showModalBottomSheet(
  context: context,
  isScrollControlled: true,   // required for sheets taller than 50%
  useSafeArea: true,
  backgroundColor: AppColors.surface,
  shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheet),
  builder: (context) => const _LabelPickerSheet(),
);
```

- Always `isScrollControlled: true` — prevents content clipping on small screens
- Sheet height: `DraggableScrollableSheet` with `initialChildSize: 0.6`, `maxChildSize: 0.92` for label picker
- Handle bar (12×4 pill, `AppColors.surfaceAlt`) always shown at the top of a sheet
- Keyboard avoidance: wrap scrollable content in `Padding(padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom))`

---

## Full-screen push routes

Used for: Add Expense, Edit Expense, Monthly Income, Labels Management, Label Form, Settings, Onboarding.

- Slide up from bottom (Material 3 default on Android, sheet-style on iOS)
- App bar with a back chevron or close X depending on context:
  - Flow screens (onboarding) → no back arrow
  - Form screens (Add Expense) → close X (dismisses without saving)
  - Detail screens (Edit Expense) → back chevron

---

## Transitions

- Tab switching: no animation (instant) — tabs feel like separate surfaces, not a carousel
- Push navigation: default platform animation (slide on iOS, fade+slide on Android)
- Modal sheets: slide up with curve `Curves.easeOutCubic`
- Do not add custom page transitions unless the PRD explicitly calls for it

---

## Expense form dismiss behavior

Add Expense and Edit Expense are full-screen routes. If the user has entered any data and presses the close/back button, show a confirmation dialog:

```dart
WillPopScope(  // or PopScope in Flutter 3.22+
  onWillPop: () async {
    if (store.isDirty) {
      return await showDiscardDialog(context);
    }
    return true;
  },
)
```

`store.isDirty` is a `@computed` bool — true when any field differs from its initial value.

---

## Label picker flow

1. User taps Label field on expense form
2. `LabelPickerSheet` slides up
3. User searches or scrolls
4. **Existing label selected** → sheet pops, label set on form
5. **"Create 'X' label" tapped** → sheet transitions to `LabelFormPage` pushed on the sheet's navigator, or sheet closes and `LabelFormRoute` pushed on main router
6. Label created → returned to expense form with new label pre-selected

Preferred: push `LabelFormRoute` on the main stack and return the created label via `context.router.pop(label)`. Avoids nested navigators.

---

## Keyboard handling

- Amount field on Add Expense: `autofocus: true`, `keyboardType: TextInputType.number`
- Dismiss keyboard on scroll: wrap scrollable content with `GestureDetector(onTap: FocusScope.of(context).unfocus)`
- `resizeToAvoidBottomInset: true` on all `Scaffold`s with forms
