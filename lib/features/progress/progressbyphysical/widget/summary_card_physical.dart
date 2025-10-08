import 'package:flutter/material.dart';
import 'package:michaelcurranmc/features/progress/model/physical_interval.dart';
import 'package:michaelcurranmc/features/progress/model/weight_summary.dart';
import 'package:michaelcurranmc/features/progress/progressbyphysical/widget/stat_cards_physical.dart';

class SummaryCardsPhysical extends StatelessWidget {
  final PhysicalInterval? interval;
  final bool isLoading;
  final WeightSummary? weightSummary;

  const SummaryCardsPhysical({
    super.key,
    this.interval,
    this.isLoading = false,
    this.weightSummary,
  });

  String _formatDouble(double? v, {int fractionDigits = 1}) {
    if (v == null) return '—';
    return v.toStringAsFixed(fractionDigits);
  }

  @override
  Widget build(BuildContext context) {
    final bmiDisplay = isLoading ? '...' : _formatDouble(interval?.avgBmi, fractionDigits: 2);
    final avgWeight = weightSummary?.averageWeightKg ??
        interval?.avgWeightKg;
    final records = weightSummary?.recordCount;
    final weightDisplay = isLoading
        ? '...'
        : '${_formatDouble(avgWeight, fractionDigits: 1)} Kg';
    final weightLabelSuffix = (records != null && !isLoading)
        ? ' (${records.toString()} records)'
        : '';
    final fatDisplay = isLoading
        ? '...'
        : '${_formatDouble(interval?.avgFatPercentage, fractionDigits: 1)}%';
    final vo2Display = isLoading
        ? '...'
        : _formatDouble(interval?.avgVo2Max, fractionDigits: 1);

    return SizedBox(
      width: 343,
      height: 210, // increased from 187 to avoid overflow
      child: GridView.count(
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 160 /92, // each card ~160x92
        children: [
          StatCardsPhysical(
            emoji: "",
            value: weightDisplay,
            label: "Avg Weight$weightLabelSuffix",
            color: Colors.redAccent,
          ),
          StatCardsPhysical(
            emoji: "",
            value: bmiDisplay,
            label: "Current BMI",
            color: Colors.greenAccent,
          ),
          StatCardsPhysical(
            emoji: "",
            value: fatDisplay,
            label: "Body Fat%",
            color: Colors.blueAccent,
          ),
          StatCardsPhysical(
            emoji: "",
            value: vo2Display,
            label: "VO2 Max",
            color: Colors.orangeAccent,
          ),
        ],
      ),
    );
  }
}
