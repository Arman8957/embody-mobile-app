import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';

class PlanCard extends StatelessWidget {
  final Map<String, dynamic> workout;
  final VoidCallback? onAddToPlan;
  final VoidCallback? onStartNow;

  const PlanCard({
    super.key,
    required this.workout,
    this.onAddToPlan,
    this.onStartNow,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.plancardsColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.orrenge, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          SizedBox(height: 16),
          _buildStats(),
          SizedBox(height: 16),
          _buildButtons(),
        ],
      ),
    );
  }

  Widget _buildHeader() => Row(
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              workout['title'],
              style: getTextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 8),
            Text(
              workout['creator'],
              style: getTextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.orrenge,
              ),
            ),
          ],
        ),
      ),
      Icon(Icons.more_horiz, color: AppColors.textPrimary, size: 32),
    ],
  );

  Widget _buildStats() => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      _statItem(workout['exercises'].toString(), 'Exes'),
      _statItem(workout['sets'].toString(), 'Sets'),
      _statItem(workout['reps'].toString(), 'Reps'),
      _statItem(workout['duration'], 'Duration'),
      _statItem(workout['volume'], 'Volume'),
    ],
  );

  Widget _statItem(String value, String label) => Column(
    children: [
      Text(
        value,
        style: getTextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      SizedBox(height: 12),
      Text(
        label,
        style: getTextStyle(fontSize: 12, color: AppColors.textSecondary),
      ),
    ],
  );

  Widget _buildButtons() => Row(
    children: [
      Expanded(
        child: Container(
          alignment: Alignment.center,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.orrenge,
            borderRadius: BorderRadius.circular(8),
          ),
          child: InkWell(
            onTap: onStartNow,
            borderRadius: BorderRadius.circular(8),
            child: Text(
              'Start Now',
              style: getTextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textWhite,
              ),
            ),
          ),
        ),
      ),
    ],
  );
}
