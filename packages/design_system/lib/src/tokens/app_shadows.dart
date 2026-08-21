import 'package:flutter/widgets.dart';

/// Shadow tokens for MoneyWise, extracted from the design handover.
abstract final class AppShadows {
  /// Generic card shadow.
  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x080E1218),
      blurRadius: 2,
      offset: Offset(0, 1),
    ),
    BoxShadow(
      color: Color(0x280E1218),
      blurRadius: 24,
      spreadRadius: -16,
      offset: Offset(0, 8),
    ),
  ];

  /// Selected pill in the month strip picker — tighter and slightly stronger
  /// than [card], so the active month lifts off the page background.
  static const List<BoxShadow> pill = [
    BoxShadow(
      color: Color(0x2914161C),
      blurRadius: 12,
      spreadRadius: -6,
      offset: Offset(0, 4),
    ),
    BoxShadow(
      color: Color(0x0D14161C),
      blurRadius: 2,
      offset: Offset(0, 1),
    ),
  ];

  /// Selected cell in the Expenses period strip — a dark pill on the page
  /// background, so it needs more lift than the light [pill].
  static const List<BoxShadow> pillDark = [
    BoxShadow(
      color: Color(0x5914161C),
      blurRadius: 16,
      spreadRadius: -8,
      offset: Offset(0, 6),
    ),
  ];

  /// FAB shadow (accent hue).
  static const List<BoxShadow> fab = [
    BoxShadow(
      color: Color(0xA54C5ED0),
      blurRadius: 26,
      spreadRadius: -8,
      offset: Offset(0, 10),
    ),
    BoxShadow(
      color: Color(0x330E1218),
      blurRadius: 6,
      offset: Offset(0, 2),
    ),
  ];

  /// Avatar shadow (accent hue at 50%).
  static const List<BoxShadow> avatar = [
    BoxShadow(
      color: Color(0x804C6CF0),
      blurRadius: 12,
      spreadRadius: -3,
      offset: Offset(0, 4),
    ),
  ];
}
