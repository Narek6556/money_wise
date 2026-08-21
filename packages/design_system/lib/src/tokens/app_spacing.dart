import 'package:flutter/widgets.dart';

/// Spacing tokens for MoneyWise (8pt base grid). Values extracted from the
/// design handover — never use arbitrary spacing.
abstract final class AppSpacing {
  static const double s2 = 2;
  static const double s4 = 4;
  static const double s6 = 6;
  static const double s8 = 8;
  static const double s9 = 9;
  static const double s11 = 11; // card pair gap, inc-row internal gap
  static const double s12 = 12; // month strip rule gap
  static const double s13 = 13; // expense row padding
  static const double s14 = 14; // mini card padding vertical
  static const double s15 = 15; // income card padding
  static const double s16 = 16; // standard page padding
  static const double s18 = 18; // savings card padding, scroll horizontal
  static const double s20 = 20; // FAB offset, page side padding
  static const double s24 = 24; // chip row bottom padding
  static const double s26 = 26; // month chevron button size
  static const double s30 = 30; // tab bar side padding
  static const double s38 = 38; // avatar size

  // Common EdgeInsets
  static const EdgeInsets pagePadding = EdgeInsets.symmetric(horizontal: s18);
  static const EdgeInsets cardPaddingMini =
      EdgeInsets.fromLTRB(s15, s14, s15, s14);
  static const EdgeInsets cardPaddingSavings =
      EdgeInsets.fromLTRB(s18, s18, s18, s16);
  static const EdgeInsets incomeCard = EdgeInsets.fromLTRB(s15, s15, s15, 7);
}
