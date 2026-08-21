import 'package:flutter/widgets.dart';

/// Typography tokens for MoneyWise. All amount/number styles include
/// tabular figures to prevent layout jitter as values change.
abstract final class AppTextStyles {
  static const List<FontFeature> _tabular = [FontFeature.tabularFigures()];

  // --- Amounts ---

  /// Savings hero card: 38px/w600.
  static const TextStyle amountHero = TextStyle(
    fontSize: 38,
    fontWeight: FontWeight.w600,
    height: 1.05,
    letterSpacing: -0.76,
    fontFeatures: _tabular,
  );

  /// Mini summary cards (expected income, total expenses): 21px/w600.
  static const TextStyle amountMini = TextStyle(
    fontSize: 21,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.42,
    fontFeatures: _tabular,
  );

  /// Inline income total (actual income card header): 21px/w600.
  static const TextStyle amountInline = TextStyle(
    fontSize: 21,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.42,
    fontFeatures: _tabular,
  );

  /// Income entry right-side amount: 14.5px/w600.
  static const TextStyle amountEntry = TextStyle(
    fontSize: 14.5,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.145,
    fontFeatures: _tabular,
  );

  /// Expense list item amount: 14.5px/w600.
  static const TextStyle amountExpense = TextStyle(
    fontSize: 14.5,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.145,
    fontFeatures: _tabular,
  );

  // --- Structural labels ---

  /// Eyebrow / section label above cards: 10.5px/w600 (uppercase at call site).
  static const TextStyle eyebrow = TextStyle(
    fontSize: 10.5,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.95,
  );

  /// Section header "Recent expenses": 15px/w600.
  static const TextStyle sectionTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.15,
  );

  // --- Expense list ---

  /// Expense description: 14.5px/w500.
  static const TextStyle expenseDesc = TextStyle(
    fontSize: 14.5,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.0725,
  );

  /// Expense meta line "Food · Jun 28": 12px/w400.
  static const TextStyle expenseMeta = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );

  // --- Income card ---

  /// Income entry name "Salary": 14.5px/w400.
  static const TextStyle incomeEntryName = TextStyle(
    fontSize: 14.5,
    fontWeight: FontWeight.w400,
  );

  // --- Chips & navigation ---

  /// Filter chip label: 13px/w500.
  static const TextStyle chipLabel = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
  );

  /// Tab bar label: 10.5px/w600.
  static const TextStyle tabLabel = TextStyle(
    fontSize: 10.5,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.105,
  );

  // --- Savings card ---

  /// Trend badge "29% rate": 12px/w600.
  static const TextStyle savingsTrend = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.12,
  );

  /// Savings status line: 13px/w500.
  static const TextStyle savingsStatus = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
  );

  // --- Goal row ---

  /// Goal label "Savings goal · 300,000 AMD": 12.5px/w500.
  static const TextStyle goalLabel = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w500,
  );

  /// Goal percentage "70%": 12.5px/w600.
  static const TextStyle goalPct = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w600,
  );

  // --- Utility ---

  /// "Add income entry" button text: 13.5px/w600.
  static const TextStyle addIncomeLabel = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w600,
  );

  /// Month selector label: 27px/w600.
  static const TextStyle monthLabel = TextStyle(
    fontSize: 27,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.54,
  );

  /// Large left-aligned page title replacing an AppBar, e.g. "Expenses":
  /// 24px/w700.
  static const TextStyle pageTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
  );

  /// "See all →" link: 13px/w500.
  static const TextStyle seeAllLink = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
  );

  // --- Bottom sheets ---

  /// Bottom sheet header title, e.g. "Expected income": 17px/w600.
  static const TextStyle sheetTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.17,
  );

  /// Input field label, e.g. "APPLIES TO": 10.5px/w600 (uppercase at call site).
  static const TextStyle fieldLabel = TextStyle(
    fontSize: 10.5,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.95,
  );

  /// Primary CTA button label, e.g. "Save": 17px/w600.
  static const TextStyle buttonLabel = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.2,
  );

  /// Regular text-field value/input text, e.g. month field, source field:
  /// 15px/w600.
  static const TextStyle fieldValue = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.075,
  );
}
