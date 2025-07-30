import 'package:flutter/material.dart';
import 'package:michaelcurranmc/features/progress/progressbyphysical/widget/stat_cards_physical.dart';
import '../../progressbydates/widget/stat_card.dart';

class SummaryCardsPhysical extends StatelessWidget {
  const SummaryCardsPhysical({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 343,
      height: 210, // increased from 187 to avoid overflow
      child: GridView.count(
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 160 /92, // each card ~160x92
        children: const [
          StatCardsPhysical(
            emoji: "",
            value: "250 Kg",
            label: "Current Workouts",
            color: Colors.redAccent,
          ),
          StatCardsPhysical(
            emoji: "",
            value: "24.9",
            label: "Current BMI",
            color: Colors.greenAccent,
          ),
          StatCardsPhysical(
            emoji: "",
            value: "15.5%",
            label: "Body Fat%",
            color: Colors.blueAccent,
          ),
          StatCardsPhysical(
            emoji: "",
            value: "45.2",
            label: "VO2 Max",
            color: Colors.orangeAccent,
          ),
        ],
      ),
    );
  }
}
