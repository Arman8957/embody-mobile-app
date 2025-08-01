import 'package:flutter/material.dart';

class LineChartPainter extends CustomPainter {
  final List<double> dataPoints;
  final List<String> xLabels;
  final double minY;
  final double maxY;

  LineChartPainter({
    required this.dataPoints,
    required this.xLabels,
    this.minY = 10,
    this.maxY = 70,
  });

  final double paddingLeft = 16;
  final double paddingBottom = 25;
  final double paddingTop = 10;
  final double paddingRight = 10;

  @override
  void paint(Canvas canvas, Size size) {
    final double chartHeight = size.height - paddingTop - paddingBottom;
    final double chartWidth = size.width - paddingLeft - paddingRight;

    final Paint gridPaint = Paint()
      ..color = const Color(0xFFE1F3E7)
      ..strokeWidth = 1.0;

    final Paint linePaint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final Paint pointPaint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.fill;

    const int ySteps = 6;
    final double yInterval = (maxY - minY) / ySteps;

    for (int i = 0; i <= ySteps; i++) {
      final double yValue = minY + i * yInterval;
      final double y = paddingTop + chartHeight - ((yValue - minY) / (maxY - minY)) * chartHeight;

      canvas.drawLine(
        Offset(paddingLeft, y),
        Offset(size.width - paddingRight, y),
        gridPaint,
      );

      final textPainter = TextPainter(
        text: TextSpan(
          text: yValue.toInt().toString(),
          style: const TextStyle(fontSize: 10, color: Colors.grey),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      textPainter.paint(canvas, Offset(paddingLeft - textPainter.width - 4, y - textPainter.height / 2));
    }

    final List<Offset> points = [];
    for (int i = 0; i < dataPoints.length; i++) {
      final double x = paddingLeft + i * (chartWidth / (dataPoints.length - 1));
      final double y = paddingTop + chartHeight - ((dataPoints[i] - minY) / (maxY - minY)) * chartHeight;
      points.add(Offset(x, y));
    }

    final path = Path();
    if (points.isNotEmpty) {
      path.moveTo(points[0].dx, points[0].dy);
      for (int i = 1; i < points.length; i++) {
        path.lineTo(points[i].dx, points[i].dy);
      }
      canvas.drawPath(path, linePaint);
    }

    for (final point in points) {
      canvas.drawCircle(point, 3.0, pointPaint);
    }

    for (int i = 0; i < xLabels.length; i++) {
      final double x = paddingLeft + i * (chartWidth / (xLabels.length - 1));
      final textPainter = TextPainter(
        text: TextSpan(
          text: xLabels[i],
          style: const TextStyle(fontSize: 10, color: Colors.grey),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      final labelX = x - textPainter.width / 2;
      final labelY = size.height - textPainter.height;
      textPainter.paint(canvas, Offset(labelX, labelY));
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
