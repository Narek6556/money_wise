import 'package:flutter/animation.dart';

/// Animation tokens for MoneyWise, extracted from the design handover.
abstract final class AppAnim {
  /// Shared easing curve: cubic-bezier(.22,.61,.36,1).
  static const Curve ease = Cubic(0.22, 0.61, 0.36, 1.0);

  /// Savings count-up (0 → value on first render).
  static const Duration savingsCountUp = Duration(milliseconds: 900);

  /// Income row height collapse when an entry is removed.
  static const Duration incomeRowRemove = Duration(milliseconds: 340);

  /// Load / rise animation per element.
  static const Duration riseIn = Duration(milliseconds: 600);

  /// Staggered rise delays per Home section.
  static const List<Duration> riseDelays = [
    Duration(milliseconds: 20),
    Duration(milliseconds: 80),
    Duration(milliseconds: 140),
    Duration(milliseconds: 200),
    Duration(milliseconds: 260),
    Duration(milliseconds: 300),
    Duration(milliseconds: 340),
  ];

  /// Goal progress bar fill.
  static const Duration goalFill = Duration(milliseconds: 1000);

  /// Chip press scale.
  static const Duration chipPress = Duration(milliseconds: 180);

  /// Chevron button / tab press transitions.
  static const Duration buttonPress = Duration(milliseconds: 180);

  /// Month selector label change.
  static const Duration monthChange = Duration(milliseconds: 200);

  /// Recent-expenses list swapping between label filters — long enough that
  /// the height change reads as a glide rather than a jump.
  static const Duration filterSwap = Duration(milliseconds: 280);
}
