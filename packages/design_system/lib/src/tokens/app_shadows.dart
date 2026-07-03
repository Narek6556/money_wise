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
