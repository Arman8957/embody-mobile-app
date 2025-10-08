import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:michaelcurranmc/features/progress/model/weight_summary.dart';

class WeightChart extends StatelessWidget {
  final Map<String, WeightSummary>? summary;
  final String selectedKey;
  final bool isLoading;

  const WeightChart({
    super.key,
    required this.summary,
    required this.selectedKey,
    this.isLoading = false,
  });

  static const List<String> _order = [
    '1week',
    '2weeks',
    '3weeks',
    '1month',
    'monthly',
    'yearly',
  ];

  @override
  Widget build(BuildContext context) {
    final selected = summary?[selectedKey];
    final points = _buildSpots();

    return SizedBox(
      width: 343,
      height: 176,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: const Color(0xFFF3F4F6),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(selected, points),
                  const SizedBox(height: 4),
                  Text(
                    selected != null
                        ? '${selected.averageWeightKg.toStringAsFixed(1)} kg'
                        : '—',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    selected != null
                        ? 'Records: ${selected.recordCount}'
                        : 'No data',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: points.isEmpty
                        ? const Center(
                            child: Text(
                              'No weight data available.',
                              style: TextStyle(fontSize: 12),
                            ),
                          )
                        : LineChart(
                            _chartData(points),
                          ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 1,
                    color: const Color(0xFFD2D6DB),
                    margin: const EdgeInsets.symmetric(vertical: 4),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "+ Add Today",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF3F3F46),
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        "BMI tracking coming soon",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color: Color(0xFF289744),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildHeader(
    WeightSummary? selected,
    List<FlSpot> points,
  ) {
    final trend = _calculateTrend(points);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Row(
          children: [
            Icon(Icons.monitor_weight, color: Colors.green, size: 20),
            SizedBox(width: 8),
            Text(
              "Weight",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 16,
                color: Color(0xFF3F3F46),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Icon(
              trend > 0
                  ? Icons.arrow_upward
                  : trend < 0
                      ? Icons.arrow_downward
                      : Icons.horizontal_rule,
              color: trend > 0
                  ? Colors.red
                  : trend < 0
                      ? Colors.green
                      : Colors.blue,
              size: 14,
            ),
            const SizedBox(width: 4),
            Text(
              trend > 0
                  ? 'Gaining'
                  : trend < 0
                      ? 'Losing'
                      : 'Stable',
              style: TextStyle(
                color: trend > 0
                    ? Colors.red
                    : trend < 0
                        ? Colors.green
                        : Colors.blue,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }

  List<FlSpot> _buildSpots() {
    if (summary == null || summary!.isEmpty) return [];
    final spots = <FlSpot>[];
    double index = 0;

    for (final key in _order) {
      final value = summary![key];
      if (value != null) {
        spots.add(FlSpot(index, value.averageWeightKg));
        index += 1;
      }
    }

    return spots;
  }

  LineChartData _chartData(List<FlSpot> spots) {
    final xs = spots.map((e) => e.y);
    final minY = xs.reduce((a, b) => a < b ? a : b);
    final maxY = xs.reduce((a, b) => a > b ? a : b);

    return LineChartData(
      borderData: FlBorderData(show: false),
      gridData: FlGridData(show: false),
      titlesData: FlTitlesData(show: false),
      minY: (minY - 5).clamp(0, double.infinity),
      maxY: maxY + 5,
      lineBarsData: [
        LineChartBarData(
          spots: spots,
          isCurved: true,
          color: Colors.blue,
          barWidth: 2,
          dotData: FlDotData(
            show: true,
            getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
              radius: 4,
              color: Colors.white,
              strokeWidth: 3,
              strokeColor: Colors.blue,
            ),
          ),
        ),
      ],
    );
  }

  double _calculateTrend(List<FlSpot> spots) {
    if (spots.length < 2) return 0;
    final first = spots.first.y;
    final last = spots.last.y;
    return last - first;
  }
}
