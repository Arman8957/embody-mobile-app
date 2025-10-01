import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart'; // Needed for the line chart
import 'package:michaelcurranmc/features/progress/progressbyphysical/screen/progressphysicaladd.dart';
import '../../progressbydates/widget/weight_chart.dart';
import '../widget/summary_card_physical.dart';
import 'dart:ui';

// NEW imports
import 'package:michaelcurranmc/features/progress/services/progress_services.dart';
import 'package:michaelcurranmc/features/progress/services/physical_progress.dart';

class ProgressByPhysical extends StatefulWidget {
  const ProgressByPhysical({super.key});

  @override
  State<ProgressByPhysical> createState() => _ProgressByPhysicalState();
}

class _ProgressByPhysicalState extends State<ProgressByPhysical> {
  final ProgressService _progressService = ProgressService();
  PhysicalProgress? _physical;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadPhysical();
  }

  Future<void> _loadPhysical() async {
    setState(() => _isLoading = true);
    final res = await _progressService.fetchAllPhysicalProgress();
    if (!mounted) return;
    setState(() {
      _physical = res;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final double contentWidth = MediaQuery.of(context).size.width * 0.9;

    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 32), // 👈 increase this value to go even lower
        child: FloatingActionButton(
          backgroundColor: const Color(0xFF22C55E),
          onPressed: () {
            showGeneralDialog(
              context: context,
              barrierDismissible: true,
              barrierLabel: "Progress Add",
              barrierColor: Colors.black.withOpacity(0.3),
              pageBuilder: (context, anim1, anim2) {
                return BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                  child: const Center(
                    child: ProgressPhysicalAdd(),
                  ),
                );
              },
              transitionDuration: const Duration(milliseconds: 250),
              transitionBuilder: (context, anim1, anim2, child) {
                return FadeTransition(
                  opacity: CurvedAnimation(parent: anim1, curve: Curves.easeOut),
                  child: child,
                );
              },
            ).then((_) => _loadPhysical()); // refresh after add dialog closes
          },
          child: const Icon(
            Icons.add,
            color: Colors.white,
            size: 28,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Column(
              children: [
                SizedBox(
                  width: contentWidth,
                  child: SummaryCardsPhysical(
                    interval: _physical?.interval('1week'), // show 1week summary by default
                    isLoading: _isLoading,
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: contentWidth,
                  child: WeightChart(),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: contentWidth,
                  child: _buildBodyCompositionCard(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBodyCompositionCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.monitor_weight, color: Colors.green),
              const SizedBox(width: 8),
              const Text(
                'Body Composition',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Color(0xFF18181B),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF22C55E).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.arrow_upward, size: 16, color: Color(0xFF22C55E)),
                    SizedBox(width: 4),
                    Text(
                      "Gaining Muscle",
                      style: TextStyle(
                        color: Color(0xFF22C55E),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text(
                'Fat',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Color(0xFF18181B),
                ),
              ),
              const SizedBox(width: 25),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 12), // 👈 Right space added here
                  child: SizedBox(
                    height: 40,
                    child: LineChart(
                      LineChartData(
                        borderData: FlBorderData(show: false),
                        gridData: FlGridData(show: false),
                        titlesData: FlTitlesData(show: false),
                        lineBarsData: [
                          LineChartBarData(
                            spots: [
                              FlSpot(0, 5.5),
                              FlSpot(1, 6.5),
                              FlSpot(2, 6.3),
                              FlSpot(3, 5.3),
                              FlSpot(4, 5.2),
                              FlSpot(5, 4.2),
                              FlSpot(6, 4.1),
                            ],
                            isCurved: true,
                            barWidth: 2,
                            color: const Color(0xFFDC2626),
                            dotData: FlDotData(show: true),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
