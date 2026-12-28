import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme.dart';

class LineChartPainter extends CustomPainter {
  final List<ScorePoint> points;

  const LineChartPainter({required this.points});

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;

    const double leftPad = 36;
    const double rightPad = 16;
    const double topPad = 24;
    const double bottomPad = 28;

    final double chartWidth = size.width - leftPad - rightPad;
    final double chartHeight = size.height - topPad - bottomPad;
    if (chartWidth <= 0 || chartHeight <= 0) return;

    final int minRaw = points.map((p) => p.score).reduce(math.min);
    final int maxRaw = points.map((p) => p.score).reduce(math.max);
    final double minY = ((minRaw - 30) / 50).floor() * 50.0;
    final double maxY = ((maxRaw + 30) / 50).ceil() * 50.0;
    final double rangeY = math.max(50.0, maxY - minY);

    final Paint gridPaint = Paint()
      ..color = AppColors.divider
      ..strokeWidth = 1;

    const int gridSteps = 4;
    for (int i = 0; i <= gridSteps; i++) {
      final double y = topPad + (chartHeight / gridSteps) * i;
      canvas.drawLine(
        Offset(leftPad, y),
        Offset(size.width - rightPad, y),
        gridPaint,
      );

      final int labelVal = (maxY - (rangeY / gridSteps) * i).round();
      final TextPainter tp = TextPainter(
        text: TextSpan(
          text: labelVal.toString(),
          style: const TextStyle(
            fontSize: 10,
            color: AppColors.textSecondary,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(0, y - tp.height / 2));
    }

    final List<Offset> coords = [];
    for (int i = 0; i < points.length; i++) {
      final double x = leftPad + (chartWidth / (points.length - 1)) * i;
      final double norm = (points[i].score - minY) / rangeY;
      final double y = topPad + chartHeight * (1 - norm);
      coords.add(Offset(x, y));
    }

    // Chiziq ostidagi gradient
    final Path fillPath = Path()..moveTo(coords.first.dx, topPad + chartHeight);
    for (final c in coords) {
      fillPath.lineTo(c.dx, c.dy);
    }
    fillPath
      ..lineTo(coords.last.dx, topPad + chartHeight)
      ..close();

    final Paint fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.primary.withAlpha(65),
          AppColors.primary.withAlpha(5),
        ],
      ).createShader(Rect.fromLTWH(leftPad, topPad, chartWidth, chartHeight));
    canvas.drawPath(fillPath, fillPaint);

    // Asosiy chiziq
    final Path linePath = Path()..moveTo(coords.first.dx, coords.first.dy);
    for (int i = 1; i < coords.length; i++) {
      linePath.lineTo(coords[i].dx, coords[i].dy);
    }
    final Paint linePaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(linePath, linePaint);

    // Nuqtalar va yozuvlar
    for (int i = 0; i < points.length; i++) {
      final Offset c = coords[i];
      canvas.drawCircle(c, 5.5, Paint()..color = Colors.white);
      canvas.drawCircle(
        c,
        4,
        Paint()
          ..color = AppColors.primary
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5,
      );

      final TextPainter valTp = TextPainter(
        text: TextSpan(
          text: points[i].score.toString(),
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      valTp.paint(canvas, Offset(c.dx - valTp.width / 2, c.dy - 18));

      final TextPainter lblTp = TextPainter(
        text: TextSpan(
          text: points[i].label,
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.textSecondary,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      lblTp.paint(
        canvas,
        Offset(c.dx - lblTp.width / 2, topPad + chartHeight + 8),
      );
    }
  }

  @override
  bool shouldRepaint(covariant LineChartPainter oldDelegate) {
    return oldDelegate.points != points;
  }
}

class ScoreLineChart extends StatelessWidget {
  final List<ScorePoint> points;
  final double height;

  const ScoreLineChart({
    super.key,
    required this.points,
    this.height = 220,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: CustomPaint(
        painter: LineChartPainter(points: points),
      ),
    );
  }
}
