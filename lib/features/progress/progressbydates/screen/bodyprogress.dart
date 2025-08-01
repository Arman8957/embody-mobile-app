import 'package:flutter/material.dart';
import '../widget/personal_records.dart';

class BodyProgressScreen extends StatelessWidget {
  const BodyProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          iconSize: 18, // Ensures the icon is 24x24
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 24),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Chest Progress',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {
              // TODO: Implement more options
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ProgressCard(),
            const SizedBox(height: 24.0),
            const PersonalRecords(),
          ],
        ),
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 343,
      height: 302,
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: const Color(0xFFD2D6DB)),
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Bench Press',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Est. 1 Rep Max',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 16.0),
          // Graph box
          Container(
            width: 343,
            height: 205,
            decoration: BoxDecoration(
              color: const Color(0xFFF6FCF8),
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(color: const Color(0xFFA4E0B3)),
            ),
            padding: const EdgeInsets.all(8.0),
            child: CustomPaint(
              painter: _LineChartPainter(),
              child: Container(), // Required for sizing
            ),
          ),
        ],
      ),
    );
  }
}

class _LineChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint gridPaint = Paint()
      ..color = Colors.grey[300]!
      ..strokeWidth = 1.0;

    final Paint linePaint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final Paint pointPaint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.fill;

    final yValues = [10, 20, 30, 40, 50, 60, 70];
    for (int i = 0; i < yValues.length; i++) {
      final y = size.height - (i * (size.height / (yValues.length - 1)));
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);

      final textPainter = TextPainter(
        text: TextSpan(
          text: '${yValues[i]}',
          style: TextStyle(fontSize: 10, color: Colors.grey[600]),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      textPainter.paint(canvas, Offset(-20, y - 6));
    }

    final points = [
      Offset(size.width * 0.05, size.height * 0.8),
      Offset(size.width * 0.20, size.height * 0.6),
      Offset(size.width * 0.35, size.height * 0.65),
      Offset(size.width * 0.50, size.height * 0.7),
      Offset(size.width * 0.65, size.height * 0.4),
      Offset(size.width * 0.80, size.height * 0.3),
      Offset(size.width * 0.95, size.height * 0.1),
    ];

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
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
