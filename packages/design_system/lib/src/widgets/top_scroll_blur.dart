import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Progressive frosted-glass fade for the very top of a scrollable page —
/// content passing underneath the status bar smoothly blurs away instead of
/// being clipped by a hard edge. Pair with [contentTopPadding] as the scroll
/// view's top padding so nothing is blurred at rest — only once scrolled
/// does content reach the zone.
///
/// A single `BackdropFilter` masked by a `ShaderMask` looks like a genuine
/// fade in theory, but `ShaderMask` doesn't reliably fade a `BackdropFilter`'s
/// sampled-and-blurred backdrop in practice — it renders as a hard-edged
/// blur block. Instead this stacks several thin horizontal bands, each with
/// its own blur sigma and opacity ramping down to zero, which reads as a
/// smooth gradient with no visible seam.
class TopScrollBlur extends StatelessWidget {
  const TopScrollBlur({super.key});

  /// Extra height the blur zone extends below the status bar.
  static const zoneExtra = 40.0;

  static const _bands = 20;
  static const _maxSigma = 15.0;
  static const _maxOpacity = 1.0;

  /// Top padding a scroll view's content should use so nothing sits inside
  /// the blur zone at rest. Pass [extra] for additional breathing room
  /// before the first visible element (e.g. `AppSpacing.s8`).
  static double contentTopPadding(BuildContext context, {double extra = 0}) =>
      MediaQuery.paddingOf(context).top + extra;

  @override
  Widget build(BuildContext context) {
    final zoneHeight = MediaQuery.paddingOf(context).top + zoneExtra;
    final bandHeight = zoneHeight / _bands;
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      height: zoneHeight,
      child: IgnorePointer(
        child: Column(
          children: [for (var i = 0; i < _bands; i++) _band(i, bandHeight)],
        ),
      ),
    );
  }

  Widget _band(int index, double height) {
    final strength = 1 - index / (_bands - 1);
    return Opacity(
      opacity: _maxOpacity * strength,
      child: ClipRect(
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(
            sigmaX: _maxSigma * strength,
            sigmaY: _maxSigma * strength,
          ),
          child: SizedBox(height: height, width: double.infinity),
        ),
      ),
    );
  }
}
