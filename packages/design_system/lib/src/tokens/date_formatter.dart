import 'package:intl/intl.dart';

/// Cached day formatters for list-heavy screens (expense cards, date group
/// headers). Constructing a `DateFormat` loads locale symbol data, so hot
/// paths that format a date per list item — called as each cell first
/// scrolls into view — reuse one instance per locale instead of allocating
/// on every item build.
abstract final class DateFormatter {
  static final _monthDayByLocale = <String, DateFormat>{};

  /// `Jul 24` — used for expense cards and date group headers.
  static String monthDay(String locale, DateTime date) =>
      (_monthDayByLocale[locale] ??= DateFormat.MMMd(locale)).format(date);
}
