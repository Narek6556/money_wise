import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:money_wise/features/analytics/presentation/store/analytics_store.dart';
import 'package:money_wise_design_system/design_system.dart';

/// Ring chart of category spend for the month, with the total shown in the
/// center — the numeric equivalent of the wireframe's conic-gradient donut.
class SpendingDonutChart extends StatelessWidget {
  const SpendingDonutChart({
    super.key,
    required this.segments,
    required this.centerAmount,
  });

  final List<CategoryBreakdown> segments;
  final int centerAmount;

  static const double _size = 128;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _size,
      height: _size,
      child: CustomPaint(
        painter: _DonutPainter(segments),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                CurrencyFormatter.formatNumber(centerAmount),
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.34,
                  color: AppColors.fg,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(height: 1),
              const Text(
                'AMD',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.faint,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  _DonutPainter(this.segments);

  final List<CategoryBreakdown> segments;

  static const double _strokeWidthFraction = 0.08;

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = size.width * _strokeWidthFraction;
    final rect = Rect.fromLTWH(
      strokeWidth / 2,
      strokeWidth / 2,
      size.width - strokeWidth,
      size.height - strokeWidth,
    );
    final total = segments.fold<int>(0, (sum, s) => sum + s.amount);

    if (total <= 0) {
      final paint = Paint()
        ..color = AppColors.border
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth;
      canvas.drawArc(rect, 0, 2 * math.pi, false, paint);
      return;
    }

    var startAngle = -math.pi / 2;
    for (final segment in segments) {
      final sweep = (segment.amount / total) * 2 * math.pi;
      final paint = Paint()
        ..color = AppColors.fromHex(segment.label.color)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(rect, startAngle, sweep, false, paint);
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) =>
      !identical(oldDelegate.segments, segments);
}
