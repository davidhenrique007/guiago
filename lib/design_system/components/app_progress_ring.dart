import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_motion.dart';
import '../../app/theme/app_typography.dart';

/// A circular progress indicator with a gradient arc (blue to
/// emerald) and the percentage in the middle. The value animates when
/// it changes (motion communicates progress, master spec §9).
class AppProgressRing extends StatelessWidget {
  const AppProgressRing({required this.value, this.size = 92, super.key});

  /// 0.0–1.0
  final double value;
  final double size;

  /// The percentage shown: 0–100, rounded.
  static int percent(double value) => (value.clamp(0, 1) * 100).round();

  @override
  Widget build(BuildContext context) {
    final double clamped = value.clamp(0, 1).toDouble();
    return SizedBox(
      width: size,
      height: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: clamped),
        duration: AppDurations.slow,
        curve: AppCurves.standard,
        builder: (BuildContext context, double animated, _) {
          return CustomPaint(
            painter: AppProgressRingPainter(
              value: animated,
              track: AppColors.border,
              start: const Color(0xFF168CFF),
              end: AppColors.primary,
            ),
            child: Center(
              child: Text(
                '${percent(clamped)}%',
                style: AppTypography.titleLarge,
              ),
            ),
          );
        },
      ),
    );
  }
}

class AppProgressRingPainter extends CustomPainter {
  const AppProgressRingPainter({
    required this.value,
    required this.track,
    required this.start,
    required this.end,
  });

  final double value;
  final Color track;
  final Color start;
  final Color end;

  static const double _stroke = 9;

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    final Rect arc = rect.deflate(_stroke / 2);
    canvas.drawArc(
      arc,
      0,
      2 * math.pi,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = _stroke
        ..color = track,
    );
    if (value <= 0) return;
    canvas.save();
    // Start at 12 o'clock.
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(-math.pi / 2);
    canvas.translate(-size.width / 2, -size.height / 2);
    canvas.drawArc(
      arc,
      0,
      2 * math.pi * value,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = _stroke
        ..shader = SweepGradient(
          colors: <Color>[start, end],
          endAngle: 2 * math.pi,
        ).createShader(rect),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(AppProgressRingPainter oldDelegate) =>
      oldDelegate.value != value ||
      oldDelegate.track != track ||
      oldDelegate.start != start ||
      oldDelegate.end != end;
}
