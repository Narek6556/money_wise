# Design System

Tokens extracted from `.claude/ui/previews/home.html` `:root {}`.
Live reference: open `home.html` in a browser.
All hex values are sRGB approximations of the source oklch values — use these for Flutter.

---

## Colors → `lib/core/theme/app_colors.dart`

```dart
abstract final class AppColors {
  // --- Backgrounds ---
  static const Color bg         = Color(0xFFF4F4F9); // --bg        oklch(96.5% 0.004 255) page/scaffold
  static const Color surface    = Color(0xFFFFFFFF); // --surface   #ffffff  card bg
  static const Color surface2   = Color(0xFFFAFAFD); // --surface-2 oklch(98.5% 0.003 255) hover, alt rows

  // --- Foregrounds ---
  static const Color fg         = Color(0xFF1C1C26); // --fg        oklch(24% 0.02 260)  primary text
  static const Color fgSoft     = Color(0xFF3A3A4A); // --fg-soft   oklch(38% 0.018 260) secondary text
  static const Color muted      = Color(0xFF8A8A9A); // --muted     oklch(56% 0.014 260) captions, eyebrows
  static const Color faint      = Color(0xFFABABBA); // --faint     oklch(72% 0.012 260) tab inactive, sub-labels

  // --- Borders ---
  static const Color border     = Color(0xFFE8E8EE); // --border    oklch(92% 0.005 260) card borders, dividers
  static const Color border2    = Color(0xFFD8D8E0); // --border-2  oklch(88% 0.006 260) chip borders, buttons

  // --- Accent (FAB, links, goal bar, active states) ---
  static const Color accent     = Color(0xFF4E6CF0); // --accent    oklch(56% 0.13 252)
  static const Color accent2    = Color(0xFF3A56D8); // --accent-2  oklch(50% 0.14 252)  gradient end

  // --- Success / Savings (semantic only — never use for decoration) ---
  static const Color success    = Color(0xFF2EA65C); // --success   oklch(58% 0.11 158)  savings text
  static const Color successBg  = Color(0xFFEAF7EF); // --success-bg oklch(96% 0.04 158) savings card gradient start
  static const Color successBd  = Color(0xFFB8E4CC); // --success-bd oklch(88% 0.06 158) savings card border

  // --- Label data colors (calm, desaturated — appear on swatches, chips, charts) ---
  static const Color lHousing   = Color(0xFF4D78C4); // --l-housing   oklch(60% 0.085 255) desaturated blue
  static const Color lFood      = Color(0xFFD09838); // --l-food      oklch(72% 0.12 68)   warm amber
  static const Color lTransport = Color(0xFF3AACBC); // --l-transport oklch(66% 0.085 195) teal
  static const Color lShopping  = Color(0xFF906ABE); // --l-shopping  oklch(62% 0.10 300)  violet
  static const Color lHealth    = Color(0xFFCC6055); // --l-health    oklch(66% 0.11 18)   coral
}
```

### Color usage table

| CSS variable | Flutter constant | Usage |
|---|---|---|
| `--bg` | `AppColors.bg` | Scaffold background, page bg |
| `--surface` | `AppColors.surface` | Card, sheet, dialog background |
| `--surface-2` | `AppColors.surface2` | Hover row bg, alt row bg |
| `--fg` | `AppColors.fg` | Primary text, active tab icon |
| `--fg-soft` | `AppColors.fgSoft` | Secondary text, income entry names |
| `--muted` | `AppColors.muted` | Captions, eyebrow labels, meta text |
| `--faint` | `AppColors.faint` | Inactive tab icons, sub-labels |
| `--border` | `AppColors.border` | Card borders, list dividers |
| `--border-2` | `AppColors.border2` | Chip borders, button borders, remove btn |
| `--accent` | `AppColors.accent` | FAB, links, "Add income" btn, goal % text |
| `--accent-2` | `AppColors.accent2` | FAB gradient end, goal bar gradient end |
| `--success` | `AppColors.success` | Savings amount text, status line, trend badge |
| `--success-bg` | `AppColors.successBg` | Savings card gradient start (top) |
| `--success-bd` | `AppColors.successBd` | Savings card border, goal divider |
| `--l-housing` | `AppColors.lHousing` | Housing label dot, swatch, chart segment |
| `--l-food` | `AppColors.lFood` | Food label dot, swatch, chart segment |
| `--l-transport` | `AppColors.lTransport` | Transport label |
| `--l-shopping` | `AppColors.lShopping` | Shopping label |
| `--l-health` | `AppColors.lHealth` | Health label |

**Do not use `success` / `successBg` / `successBd` for anything other than a positive savings state.**

---

## Typography → `lib/core/theme/app_text_styles.dart`

Source: CSS classes on `home.html`. Flutter font-weight equivalents: CSS 450 → `w400`, 550 → `w600` (no w500-and-a-half in Flutter), 600 → `w600`, 700 → `w700`.

```dart
abstract final class AppTextStyles {
  // System font stack: -apple-system → ThemeData default (no google_fonts needed)
  // All amount/number styles include FontFeature.tabularFigures()

  static const List<FontFeature> _tabular = [FontFeature.tabularFigures()];

  // --- Amounts ---

  /// Savings hero card: 38px/w600, lh 1.05  (.savings .big)
  static const TextStyle amountHero = TextStyle(
    fontSize: 38,
    fontWeight: FontWeight.w600,
    height: 1.05,
    letterSpacing: -0.02 * 38,  // ≈ -0.76
    fontFeatures: _tabular,
  );

  /// Mini summary cards (expected income, total expenses): 21px/w600  (.mini .amt)
  static const TextStyle amountMini = TextStyle(
    fontSize: 21,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.02 * 21,  // ≈ -0.42
    fontFeatures: _tabular,
  );

  /// Inline income total (actual income card header): 21px/w600  (.income .ihead .amt)
  static const TextStyle amountInline = TextStyle(
    fontSize: 21,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.42,
    fontFeatures: _tabular,
  );

  /// Currency suffix on amountHero / amountMini (.amt .cur): 62% of parent size/w600
  /// Build dynamically: TextStyle(fontSize: parentSize * 0.62, fontWeight: w600, color: AppColors.muted)

  /// Income entry right-side amount (.inc-row .ria): 14.5px/w600
  static const TextStyle amountEntry = TextStyle(
    fontSize: 14.5,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.01 * 14.5,
    fontFeatures: _tabular,
  );

  /// Expense list item amount (.exp .ea): 14.5px/w600
  static const TextStyle amountExpense = TextStyle(
    fontSize: 14.5,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.01 * 14.5,
    fontFeatures: _tabular,
  );

  // --- Structural labels ---

  /// Eyebrow / section label above cards (.eyebrow): 10.5px/w600 uppercase
  static const TextStyle eyebrow = TextStyle(
    fontSize: 10.5,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.09 * 10.5,  // ≈ 0.95
    // color: AppColors.faint (set at call site)
  );

  /// Section header "Recent expenses" (.sec .t): 15px/w600
  static const TextStyle sectionTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.01 * 15,
  );

  // --- Expense list ---

  /// Expense description (.exp .desc): 14.5px/w500
  static const TextStyle expenseDesc = TextStyle(
    fontSize: 14.5,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.005 * 14.5,
  );

  /// Expense meta line "Food · Jun 28" (.exp .meta): 12px/w400
  static const TextStyle expenseMeta = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    // color: AppColors.muted
  );

  // --- Income card ---

  /// Income entry name "Salary" (.inc-row .nm): 14.5px/w400
  static const TextStyle incomeEntryName = TextStyle(
    fontSize: 14.5,
    fontWeight: FontWeight.w400,
    // color: AppColors.fgSoft
  );

  // --- Chips & navigation ---

  /// Filter chip label (.chip): 13px/w500
  static const TextStyle chipLabel = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
  );

  /// Tab bar label (.tab span): 10.5px/w600
  static const TextStyle tabLabel = TextStyle(
    fontSize: 10.5,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.01 * 10.5,
  );

  // --- Savings card ---

  /// Trend badge "29% rate" (.savings .trend): 12px/w600
  static const TextStyle savingsTrend = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.01 * 12,
  );

  /// Savings status line (.savings .status): 13px/w500
  static const TextStyle savingsStatus = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    // color: AppColors.success
  );

  // --- Goal row ---

  /// Goal label "Savings goal · 300,000 AMD" (.goal .gl): 12.5px/w500
  static const TextStyle goalLabel = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w500,
    // color: AppColors.muted; bold span uses AppColors.fgSoft w600
  );

  /// Goal percentage "70%" (.goal .gp): 12.5px/w600
  static const TextStyle goalPct = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w600,
    // color: AppColors.accent
  );

  // --- Utility ---

  /// "Add income entry" button text (.add-inc): 13.5px/w600
  static const TextStyle addIncomeLabel = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w600,
    // color: AppColors.accent
  );

  /// Month selector label (.mlabel — HTML overrides to 27px): 27px/w600
  static const TextStyle monthLabel = TextStyle(
    fontSize: 27,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.02 * 27,
  );

  /// "See all →" link (.sec .see): 13px/w500
  static const TextStyle seeAllLink = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    // color: AppColors.muted
  );
}
```

---

## Border Radius → `AppRadius`

```dart
abstract final class AppRadius {
  // From CSS --r-lg: 20px, --r-md: 15px, --r-sm: 11px
  static const double lg   = 20; // card corners
  static const double md   = 15; // inner elements
  static const double sm   = 11; // small buttons, tags

  // Derived constants
  static const double chip  = 17; // filter chips (height 34 / 2)
  static const double fab   = 26; // circular FAB (height 52 / 2)
  static const double sheet = 20; // bottom sheet top corners (same as lg)

  // BorderRadius helpers
  static const BorderRadius card    = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius chipBr  = BorderRadius.all(Radius.circular(chip));
  static const BorderRadius sheetBr = BorderRadius.vertical(top: Radius.circular(sheet));
  static const BorderRadius avatar  = BorderRadius.all(Radius.circular(999)); // 38×38 → fully circular
}
```

---

## Spacing

8pt base grid. Allowed values extracted from CSS padding/gap/margin values in `home.html`:

```dart
abstract final class AppSpacing {
  static const double s4  = 4;
  static const double s8  = 8;
  static const double s9  = 9;
  static const double s11 = 11;  // card pair gap, inc-row internal gap
  static const double s13 = 13;  // expense row padding
  static const double s14 = 14;  // mini card padding horizontal
  static const double s15 = 15;  // income card padding
  static const double s16 = 16;  // standard page padding
  static const double s18 = 18;  // savings card padding, scroll horizontal
  static const double s20 = 20;  // FAB right/bottom offset, page side padding
  static const double s24 = 24;  // chip row bottom padding
  static const double s26 = 26;  // month chevron button size
  static const double s30 = 30;  // tab bar side padding
  static const double s38 = 38;  // avatar size

  // Common EdgeInsets
  static const EdgeInsets pagePadding     = EdgeInsets.symmetric(horizontal: s18);
  static const EdgeInsets cardPaddingMini = EdgeInsets.fromLTRB(s15, s14, s15, s14);
  static const EdgeInsets cardPaddingSavings = EdgeInsets.fromLTRB(s18, s18, s18, s16);
  static const EdgeInsets incomeCard      = EdgeInsets.fromLTRB(s15, s15, s15, 7);
}
```

**Never use arbitrary spacing values.** If a value isn't in this list, round to the nearest allowed value or add it here with a comment citing the source.

---

## Shadows

Extracted from CSS `box-shadow` rules:

```dart
abstract final class AppShadows {
  /// Generic card shadow (.card)
  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x080E1218), // rgba(20,22,28,.03)
      blurRadius: 2,
      offset: Offset(0, 1),
    ),
    BoxShadow(
      color: Color(0x280E1218), // rgba(20,22,28,.16)
      blurRadius: 24,
      spreadRadius: -16,
      offset: Offset(0, 8),
    ),
  ];

  /// FAB shadow (.fab)
  static const List<BoxShadow> fab = [
    BoxShadow(
      color: Color(0xA54C5ED0), // oklch(52% 0.14 252 / .65) — accent hue
      blurRadius: 26,
      spreadRadius: -8,
      offset: Offset(0, 10),
    ),
    BoxShadow(
      color: Color(0x330E1218), // rgba(20,22,28,.2)
      blurRadius: 6,
      spreadRadius: 0,
      offset: Offset(0, 2),
    ),
  ];

  /// Avatar shadow (.avatar)
  static const List<BoxShadow> avatar = [
    BoxShadow(
      color: Color(0x804C6CF0), // oklch(56% 0.13 252 / .5) — accent hue at 50%
      blurRadius: 12,
      spreadRadius: -3,
      offset: Offset(0, 4),
    ),
  ];

  /// Phone frame (demo only — not used in app)
  static const List<BoxShadow> phoneFrame = [
    BoxShadow(color: Color(0x730E1218), blurRadius: 90, spreadRadius: -20, offset: Offset(0, 40)),
    BoxShadow(color: Color(0x4D0E1218), blurRadius: 30, spreadRadius: -12, offset: Offset(0, 12)),
  ];
}
```

---

## Animation

Extracted from JS and CSS transition values:

```dart
abstract final class AppAnim {
  /// --ease in CSS: cubic-bezier(.22,.61,.36,1) — used everywhere
  static const Curve ease = Cubic(0.22, 0.61, 0.36, 1.0);

  /// Savings count-up (0 → value on first render)
  static const Duration savingsCountUp = Duration(milliseconds: 900);

  /// Income row height collapse when entry removed
  static const Duration incomeRowRemove = Duration(milliseconds: 340);
  // CSS: height .32s (height), opacity .24s (fade)
  // In Flutter: AnimatedSize + FadeTransition, or use SizeTransition

  /// Load / rise animation per element (.anim { animation: rise 0.6s })
  static const Duration riseIn = Duration(milliseconds: 600);
  // Staggered delays from HTML:
  //   header:          20ms
  //   summary pair:    80ms
  //   income card:    140ms
  //   savings card:   200ms
  //   section header: 260ms
  //   chips:          300ms
  //   expense list:   340ms

  static const List<Duration> riseDelays = [
    Duration(milliseconds: 20),
    Duration(milliseconds: 80),
    Duration(milliseconds: 140),
    Duration(milliseconds: 200),
    Duration(milliseconds: 260),
    Duration(milliseconds: 300),
    Duration(milliseconds: 340),
  ];

  /// Goal progress bar fill (width: 0 → target%)
  static const Duration goalFill = Duration(milliseconds: 1000); // CSS: 1s

  /// Chip / button press scale (.18s)
  static const Duration chipPress = Duration(milliseconds: 180);

  /// Chevron button / tab transitions (.18s)
  static const Duration buttonPress = Duration(milliseconds: 180);

  /// Month selector label change: 200ms
  static const Duration monthChange = Duration(milliseconds: 200);
}
```

**Prefer-reduced-motion rule:** Wrap all animations with a check:
```dart
// In a HookWidget:
final reduceMotion = MediaQuery.of(context).disableAnimations;
// If true: skip count-up, set goal fill immediately, skip rise delays
```

---

## Do Not Rules

- **Never hardcode colors** — always `AppColors.x`
- **Never use `Text()` without a named style** from `AppTextStyles`
- **Never use arbitrary spacing values** — all padding/gap from `AppSpacing`
- **`AppColors.success` is semantic only** — never use green for decoration, branding, or non-savings contexts
- **Amount/number `Text` widgets must always use a style with `fontFeatures: [FontFeature.tabularFigures()]`** — prevents layout jitter as numbers change
- **Label colors (`lHousing`, `lFood`, etc.) are data colors** — they appear on swatches, dots, chips, and charts but never as background fills on large surfaces
