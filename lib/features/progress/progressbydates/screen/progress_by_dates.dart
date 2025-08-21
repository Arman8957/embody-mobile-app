import 'dart:math';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import 'package:michaelcurranmc/features/progress/progressbydates/controller/progress_by_dates_api.dart';
import '../widget/bargraphsection.dart';
import '../widget/body_composition.dart';
import '../widget/build_summary_filter.dart';
import '../widget/musclegroupbox.dart';
import '../widget/personal_records.dart';
import '../widget/recent_milestones.dart';
import '../widget/summary_cards.dart';
import '../widget/time_filter.dart';
import '../widget/weight_chart.dart';
import '../../progressbyphysical/screen/progressbyphysical.dart';

class ProgressByDates extends StatefulWidget {
  const ProgressByDates({super.key});

  @override
  State<ProgressByDates> createState() => _ProgressByDatesState();
}

class _ProgressByDatesState extends State<ProgressByDates> {
  late Future<List<ActivityData>> _bodyCompFuture;
  String _selectedFilter = "1M";
  bool _isGymSelected = true;

  @override
  void initState() {
    super.initState();
    _bodyCompFuture = fetchBodyCompositionData();
  }

  void _handleFilterChange(String newFilter) {
    setState(() {
      _selectedFilter = newFilter;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top Tab Switcher
            SizedBox(
              width: 375,
              height: 36,
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _isGymSelected = true;
                        });
                      },
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: _isGymSelected ? Colors.green : Colors
                                  .transparent,
                              width: 2,
                            ),
                          ),
                        ),
                        child: Text(
                          'Gym',
                          style: TextStyle(
                            color: _isGymSelected ? Colors.green : Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _isGymSelected = false;
                        });
                      },
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: !_isGymSelected ? Colors.green : Colors
                                  .transparent,
                              width: 2,
                            ),
                          ),
                        ),
                        child: Text(
                          'Physical',
                          style: TextStyle(
                            color: !_isGymSelected ? Colors.green : Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // Time Filter
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TimeFilter(
                    selected: _selectedFilter,
                    onTap: _handleFilterChange,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // Switch between Gym and Physical views
            Expanded(
              child: _isGymSelected
                  ? _buildGymTab()
                  : const ProgressByPhysical(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGymTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          BuildSummaryFilter(filter: _selectedFilter),
          const SizedBox(height: 16),
          const SummaryCards(),
          const SizedBox(height: 16),
          const BarGraphSection(),
          const SizedBox(height: 16),
          // FutureBuilder<List<ActivityData>>(
          //   future: _bodyCompFuture,
          //   builder: (context, snapshot) {
          //     if (snapshot.connectionState == ConnectionState.waiting) {
          //       return const CircularProgressIndicator();
          //     } else if (snapshot.hasError) {
          //       return const Text('Failed to load body composition data.');
          //     } else {
          //       return BodyComposition(data: snapshot.data!);
          //     }
          //   },
          // ),
          // const SizedBox(height: 16),
          //const PersonalRecords(),
          const SizedBox(height: 16),
          MuscleGroupProgressCard(),
          const SizedBox(height: 16),
          const RecentMilestones(),
        ],
      ),
    );
  }
}