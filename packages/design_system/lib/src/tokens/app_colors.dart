import 'package:flutter/widgets.dart';

/// Color tokens for MoneyWise. sRGB approximations of the source oklch values.
abstract final class AppColors {
  // --- Backgrounds ---
  static const Color bg = Color(0xFFF4F4F9); // page / scaffold
  static const Color surface = Color(0xFFFFFFFF); // card bg
  static const Color surface2 = Color(0xFFFAFAFD); // hover, alt rows

  // --- Foregrounds ---
  static const Color fg = Color(0xFF1C1C26); // primary text
  static const Color fgSoft = Color(0xFF3A3A4A); // secondary text
  static const Color muted = Color(0xFF8A8A9A); // captions, eyebrows, meta
  static const Color faint = Color(0xFFABABBA); // tab inactive, sub-labels

  // --- Borders ---
  static const Color border = Color(0xFFE8E8EE); // card borders, dividers
  static const Color border2 = Color(0xFFD8D8E0); // chip / button borders

  // --- Accent ---
  static const Color accent = Color(0xFF4E6CF0); // FAB, links, active states
  static const Color accent2 = Color(0xFF3A56D8); // gradient end

  // --- Success / Savings (semantic only) ---
  static const Color success = Color(0xFF2EA65C); // savings text
  static const Color successBg = Color(0xFFEAF7EF); // savings card gradient start
  static const Color successBd = Color(0xFFB8E4CC); // savings card border

  // --- Error / Negative (semantic only — destructive actions, negative savings) ---
  static const Color error = Color(0xFFE5484D); // destructive / negative
  static const Color errorBg = Color(0xFFFDECEC); // negative card bg
  static const Color errorBd = Color(0xFFF4C7C7); // negative card border

  // --- Label data colors (swatches, dots, chips, charts — never large fills) ---
  static const Color lHousing = Color(0xFF4D78C4);
  static const Color lFood = Color(0xFFD09838);
  static const Color lTransport = Color(0xFF3AACBC);
  static const Color lShopping = Color(0xFF906ABE);
  static const Color lHealth = Color(0xFFCC6055);

  /// Parses a `#RRGGBB` (or `#AARRGGBB`) hex string into a [Color],
  /// falling back to [muted] when the string is malformed.
  static Color fromHex(String hex) {
    var value = hex.replaceFirst('#', '');
    if (value.length == 6) value = 'FF$value';
    final parsed = int.tryParse(value, radix: 16);
    return parsed == null ? muted : Color(parsed);
  }
}
