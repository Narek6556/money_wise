import 'package:intl/intl.dart';

/// Single entry point for formatting money. Always format AMD amounts through
/// this — never call `NumberFormat` directly in a widget.
abstract final class CurrencyFormatter {
  static final NumberFormat _grouped = NumberFormat('#,###', 'en_US');

  /// `8000` → `8,000 AMD`.
  static String format(int amount, {String currency = 'AMD'}) =>
      '${_grouped.format(amount)} $currency';

  /// Number portion only, e.g. `8000` → `8,000` (suffix rendered separately).
  static String formatNumber(int amount) => _grouped.format(amount);

  /// `1500000` → `1.5M AMD` for charts/chips.
  static String formatCompact(int amount, {String currency = 'AMD'}) {
    if (amount >= 1000000) {
      return '${(amount / 1000000).toStringAsFixed(1)}M $currency';
    }
    if (amount >= 1000) return '${(amount / 1000).toStringAsFixed(0)}K $currency';
    return '$amount $currency';
  }
}
