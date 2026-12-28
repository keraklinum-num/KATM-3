import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme.dart';

class GaugePainter extends CustomPainter {
  final double value;
  final double maxValue;
  final double strokeWidth;
  final bool showNeedle;

  const GaugePainter({
    required this.value,
    required this.maxValue,
    this.strokeWidth = 22,
    this.showNeedle = true,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double radius = math.min(
      size.width / 2 - strokeWidth / 2 - 4,
      size.height - strokeWidth / 2 - 14,
    );
    if (radius <= 0) return;

    final Offset center = Offset(size.width / 2, size.height - 12);
    final Rect arcRect = Rect.fromCircle(center: center, radius: radius);

    // 5 ta rangli kapsula segment (chapdan o'ngga: pi -> 2*pi)
    const List<Color> colors = AppColors.scoreBands;
    const int segments = 5;
    final double capAngle = (strokeWidth / 2) / radius;
    const double visualGap = 0.055;
    final double usableStart = math.pi + capAngle;
    final double usableEnd = 2 * math.pi - capAngle;
    final double totalUsable = usableEnd - usableStart;
    final double gapBetweenArcs = 2 * capAngle + visualGap;
    final double segmentSweep =
        (totalUsable - (segments - 1) * gapBetweenArcs) / segments;
    if (segmentSweep <= 0.02) return;

    final Paint glowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth * 1.65
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
    final Paint segPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < segments; i++) {
      final double startAngle =
          usableStart + i * (segmentSweep + gapBetweenArcs);
      glowPaint.color = colors[i].withAlpha(55);
      canvas.drawArc(arcRect, startAngle, segmentSweep, false, glowPaint);
      segPaint.color = colors[i];
      canvas.drawArc(arcRect, startAngle, segmentSweep, false, segPaint);
    }

    // Scale labels are placed along the inner edge of the colored arc.
    const labelColors = [
      AppColors.scoreBad,
      AppColors.scoreFair,
      AppColors.scoreAverage,
      AppColors.scoreGood,
      AppColors.scoreGood,
      AppColors.scoreExcellent,
    ];
    const labelCount = 6;
    for (int i = 0; i < labelCount; i++) {
      final double ratio = i / (labelCount - 1);
      final double angle = math.pi + ratio * math.pi;
      final double labelRadius = radius - strokeWidth * 0.5;
      final Offset labelOffset = Offset(
        center.dx + labelRadius * math.cos(angle),
        center.dy + labelRadius * math.sin(angle),
      );
      final TextPainter painter = TextPainter(
        text: TextSpan(
          text: (maxValue * ratio).round().toString(),
          style: TextStyle(
            color: labelColors[i].withAlpha(220),
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
      )..layout();
      painter.paint(
        canvas,
        labelOffset - Offset(painter.width / 2, painter.height / 2),
      );
    }

    if (showNeedle) {
      final double ratio =
          maxValue > 0 ? (value / maxValue).clamp(0.0, 1.0) : 0.0;
      final double needleAngle = math.pi + ratio * math.pi;

      // Ichki dekorativ yoy
      final Paint innerTrack = Paint()
        ..color = const Color(0xFFB8D9F3).withAlpha(210)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - strokeWidth - 6),
        math.pi,
        math.pi,
        false,
        innerTrack,
      );

      // Igna / strelka uchi (yoy ichida joylashadi, markazdagi raqamga tegmaydi)
      final double innerStart =
          math.max(radius - strokeWidth - 14, radius * 0.52);
      final double outerTip = radius - strokeWidth / 2 - 2;
      final double perpAngle = needleAngle + math.pi / 2;

      final Offset tip = Offset(
        center.dx + outerTip * math.cos(needleAngle),
        center.dy + outerTip * math.sin(needleAngle),
      );
      final Offset baseLeft = Offset(
        center.dx +
            innerStart * math.cos(needleAngle) +
            6 * math.cos(perpAngle),
        center.dy +
            innerStart * math.sin(needleAngle) +
            6 * math.sin(perpAngle),
      );
      final Offset baseRight = Offset(
        center.dx +
            innerStart * math.cos(needleAngle) -
            6 * math.cos(perpAngle),
        center.dy +
            innerStart * math.sin(needleAngle) -
            6 * math.sin(perpAngle),
      );

      final Path pointer = Path()
        ..moveTo(tip.dx, tip.dy)
        ..lineTo(baseLeft.dx, baseLeft.dy)
        ..lineTo(baseRight.dx, baseRight.dy)
        ..close();

      final Color needleColor = AppScoreBands.byScore(value.round()).color;
      canvas.drawPath(
        pointer,
        Paint()
          ..color = AppColors.textPrimary
          ..style = PaintingStyle.fill,
      );

      // Yoy ustidagi kichik indikator nuqta
      final Offset markerCenter = Offset(
        center.dx + radius * math.cos(needleAngle),
        center.dy + radius * math.sin(needleAngle),
      );
      canvas.drawCircle(
        markerCenter,
        strokeWidth * 0.42,
        Paint()..color = Colors.white,
      );
      canvas.drawCircle(
        markerCenter,
        strokeWidth * 0.25,
        Paint()..color = needleColor,
      );
    }
  }

  @override
  bool shouldRepaint(covariant GaugePainter oldDelegate) {
    return oldDelegate.value != value ||
        oldDelegate.maxValue != maxValue ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.showNeedle != showNeedle;
  }
}

class ScoreGauge extends StatelessWidget {
  final int score;
  final int maxScore;
  final double height;
  final double strokeWidth;
  final double scoreFontSize;
  final String? bottomCaption;
  final bool animate;

  const ScoreGauge({
    super.key,
    required this.score,
    this.maxScore = 850,
    this.height = 175,
    this.strokeWidth = 22,
    this.scoreFontSize = 42,
    this.bottomCaption,
    this.animate = true,
  });

  @override
  Widget build(BuildContext context) {
    final double begin = animate ? 0 : score.toDouble();
    final Duration duration =
        animate ? const Duration(milliseconds: 1000) : Duration.zero;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: begin, end: score.toDouble()),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, animatedValue, _) {
        final band = AppScoreBands.byScore(animatedValue.round());
        return SizedBox(
          width: double.infinity,
          height: height,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: GaugePainter(
                    value: animatedValue,
                    maxValue: maxScore.toDouble(),
                    strokeWidth: strokeWidth,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      animatedValue.round().toString(),
                      style: TextStyle(
                        fontSize: scoreFontSize,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                        height: 1.0,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      bottomCaption ?? band.labelTitle,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: band.color,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
