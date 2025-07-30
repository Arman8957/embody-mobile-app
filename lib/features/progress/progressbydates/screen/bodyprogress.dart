// bodyprogress.dart
import 'package:flutter/material.dart';

import '../widget/personal_records.dart';

/// The main screen for displaying body progress.
class BodyProgressScreen extends StatelessWidget {
  const BodyProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Light grey background
      appBar: AppBar(
        backgroundColor: Colors.white, // White app bar background
        elevation: 0, // No shadow
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            // Implemented navigation back
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Chest Progress',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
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
            // Progress Chart Card
            _ProgressCard(),
            const SizedBox(height: 24.0),
            // Personal Records Section
            const PersonalRecords(),
          ],
        ),
      ),
    );
  }
}

/// A card widget to display the progress chart.
class _ProgressCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0, // No shadow
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0), // Rounded corners
      ),
      color: Colors.white, // White card background
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Bench Press',
              style: TextStyle(
                fontSize: 18,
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
            // Chart area
            Container(
              height: 200, // Fixed height for the chart
              width: double.infinity, // Take full width
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!), // Light grey border
                borderRadius: BorderRadius.circular(8.0), // Slightly rounded corners for chart area
              ),
              child: CustomPaint(
                painter: _LineChartPainter(), // Custom painter for the chart
              ),
            ),
            const SizedBox(height: 8.0),
            // X-axis labels (days)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                Text('Sun', style: TextStyle(fontSize: 12, color: Colors.grey)),
                Text('Mon', style: TextStyle(fontSize: 12, color: Colors.grey)),
                Text('Tue', style: TextStyle(fontSize: 12, color: Colors.grey)),
                Text('Wed', style: TextStyle(fontSize: 12, color: Colors.grey)),
                Text('Thu', style: TextStyle(fontSize: 12, color: Colors.grey)),
                Text('Fri', style: TextStyle(fontSize: 12, color: Colors.grey)),
                Text('Sat', style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Custom painter to draw a simplified line chart.
class _LineChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint gridPaint = Paint()
      ..color = Colors.grey[200]!
      ..strokeWidth = 1.0;

    final Paint linePaint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final Paint pointPaint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.fill;

    // Draw horizontal grid lines and Y-axis labels
    final List<double> yValues = [10, 20, 30, 40, 50, 60, 70];
    for (int i = 0; i < yValues.length; i++) {
      final double y = size.height - (i * (size.height / (yValues.length - 1)));
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);

      // Draw Y-axis labels
      TextPainter(
        text: TextSpan(
          text: '${yValues[i].toInt()}',
          style: TextStyle(color: Colors.grey[600], fontSize: 10),
        ),
        textDirection: TextDirection.ltr,
      )
        ..layout()
        ..paint(canvas, Offset(-20, y - 6)); // Adjust position for labels
    }

    // Example data points for the line chart (simulated values)
    final List<Offset> points = [
      Offset(size.width * 0.05, size.height * 0.8), // Sun (approx 15)
      Offset(size.width * 0.20, size.height * 0.6), // Mon (approx 25)
      Offset(size.width * 0.35, size.height * 0.65), // Tue (approx 22)
      Offset(size.width * 0.50, size.height * 0.7), // Wed (approx 20)
      Offset(size.width * 0.65, size.height * 0.4), // Thu (approx 40)
      Offset(size.width * 0.80, size.height * 0.3), // Fri (approx 45)
      Offset(size.width * 0.95, size.height * 0.1), // Sat (approx 55)
    ];

    // Draw the line connecting the points
    final Path path = Path();
    if (points.isNotEmpty) {
      path.moveTo(points[0].dx, points[0].dy);
      for (int i = 1; i < points.length; i++) {
        path.lineTo(points[i].dx, points[i].dy);
      }
    }
    canvas.drawPath(path, linePaint);

    // Draw circles at each data point
    for (final point in points) {
      canvas.drawCircle(point, 3.0, pointPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false; // Only repaint if data changes, which is not the case here.
  }
}


