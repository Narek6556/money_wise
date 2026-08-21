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

  /// Compact number portion only, for dense cells where the currency is
  /// implied. Nothing spent reads as `—`.
  ///
  /// Shows the real figure whenever one decimal can carry it exactly —
  /// `12200` → `12.2k`, `13000` → `13k`, `300` → `300`. When it can't, the
  /// value is truncated (never rounded up, so it never claims more was spent
  /// than actually was) and prefixed to say so: `12250` → `~12.2k`.
  static String formatCompactNumber(int amount) {
    if (amount <= 0) return '—';
    if (amount < 1000) return '$amount';
    if (amount < 1000000) return _truncatedToTenths(amount, 1000, 'k');
    return _truncatedToTenths(amount, 1000000, 'M');
  }

  /// [amount] in tenths of [unit], rounded down, tagged `~` if that lost
  /// anything. A trailing `.0` is dropped — `13.0k` reads as `13k`.
  static String _truncatedToTenths(int amount, int unit, String suffix) {
    final tenths = amount ~/ (unit ~/ 10);
    final whole = tenths ~/ 10;
    final decimal = tenths % 10;
    final approximate = amount % (unit ~/ 10) != 0;
    final digits = decimal == 0 ? '$whole' : '$whole.$decimal';
    return '${approximate ? '~' : ''}$digits$suffix';
  }

  /// `1500000` → `1.5M AMD` for charts/chips.
  static String formatCompact(int amount, {String currency = 'AMD'}) {
    if (amount >= 1000000) {
      return '${(amount / 1000000).toStringAsFixed(1)}M $currency';
    }
    if (amount >= 1000) return '${(amount / 1000).toStringAsFixed(0)}K $currency';
    return '$amount $currency';
  }
}
