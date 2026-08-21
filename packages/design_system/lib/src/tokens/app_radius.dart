import 'package:flutter/widgets.dart';

/// Border-radius tokens for MoneyWise.
abstract final class AppRadius {
  static const double lg = 20; // card corners
  static const double md = 15; // inner elements
  static const double sm = 11; // small buttons, tags

  // Derived
  static const double chip = 17; // filter chips (height 34 / 2)
  static const double fab = 26; // circular FAB (height 52 / 2)
  static const double sheet = 20; // bottom sheet top corners

  // BorderRadius helpers
  static const BorderRadius card = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius chipBr = BorderRadius.all(Radius.circular(chip));
  static const BorderRadius sheetBr =
      BorderRadius.vertical(top: Radius.circular(sheet));
  static const BorderRadius avatar = BorderRadius.all(Radius.circular(999));
  static const BorderRadius cardMd = BorderRadius.all(Radius.circular(md));
}
