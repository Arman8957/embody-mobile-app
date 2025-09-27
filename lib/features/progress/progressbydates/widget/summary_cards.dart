import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:michaelcurranmc/features/progress/model/progress_model.dart';
import 'package:michaelcurranmc/features/progress/progressbydates/widget/progress_shimmer.dart';
// Note: Ensure this path is correct for your project structure
import 'package:michaelcurranmc/features/progress/services/progress_services.dart'; 
import 'stat_card.dart'; 

String _formatDistance(double distance) {
  // Display distance with one decimal point and append KM
  return '${distance.toStringAsFixed(1)} KM';
}

class SummaryCards extends StatelessWidget {
  final String filter; // Added filter property
  
  final ProgressService _progressService = ProgressService();

  SummaryCards({super.key, required this.filter}); // Updated constructor

  // Helper method to map the filter string to the correct ProgressSummary object
  ProgressSummary _getSummaryForFilter(ProgressModel data) {
    switch (filter) {
      case "2W":
        return data.twoWeeks;
      case "4W":
      case "1M": // Map the default "1M" state to "1month" data
        return data.oneMonth;
      case "6M":
        return data.sixMonths;
      case "1Y":
        return data.oneYear;
      // Defaulting to "Monthly" data if the filter is unknown or not set.
      default:
        return data.oneMonth;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Use FutureBuilder to handle asynchronous data fetching
    return FutureBuilder<ProgressModel>(
      // Call the service function that retrieves data
      future: _progressService.fetchUserProgress(),
      builder: (context, snapshot) {
        
        // --- 1. Loading State ---
        if (snapshot.connectionState == ConnectionState.waiting) {
          // Display a loading indicator while data is being fetched
          return ShimmerCardPlaceholder();
        }

        // --- 2. Error State ---
        if (snapshot.hasError) {
          // Display an error message if the fetch fails
          return Padding(
            padding: EdgeInsets.all(16.w),
            child: Center(
              child: Text(
                'Failed to load progress data: ${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          );
        }

        // --- 3. Success State ---
        if (snapshot.hasData) {
          final ProgressModel progressData = snapshot.data!;
          // Select the correct summary data based on the filter string
          final ProgressSummary summary = _getSummaryForFilter(progressData);

          return Wrap(
            spacing: 12.w, // Responsive horizontal spacing
            runSpacing: 12.h, // Responsive vertical spacing between "runs" or rows
            children: [
              // 1. Workouts Card (Filtered Workouts)
              SizedBox(
                width: 163.5.w,
                height: 135.h,
                child: StatCard(
                  icon: Image.asset('assets/icons/firered.png'),
                  // Display totalWorkouts based on selected filter
                  value: "${summary.totalWorkouts}",
                  label: "Workouts",
                  color: Colors.redAccent,
                ),
              ),
              
              // 2. Streak Card (Overall Streak - not filtered by time period)
              SizedBox(
                width: 163.5.w,
                height: 135.h,
                child: StatCard(
                  icon: Image.asset('assets/icons/firegreen.png'),
                  // Display overall streak
                  value: "${progressData.streak} Days",
                  label: "Streak",
                  color: Colors.greenAccent,
                ),
              ),
              
              // 3. Volume Card (Filtered Weight Lifted)
              SizedBox(
                width: 163.5.w,
                height: 135.h,
                child: StatCard(
                  icon: Image.asset('assets/icons/armgym.png'),
                  // Display totalWeightLifted based on selected filter
                  value: "${summary.totalWeightLifted} KG",
                  label: "Volume",
                  color: Colors.blueAccent,
                ),
              ),
              
              // 4. Distance Card (Filtered Running Distance)
              SizedBox(
                width: 163.5.w,
                height: 135.h,
                child: StatCard(
                  icon: Image.asset('assets/icons/running.png'),
                  // Display totalRunningDistance based on selected filter
                  value: _formatDistance(summary.totalRunningDistance),
                  label: "Distance",
                  color: Colors.orangeAccent,
                ),
              ),
            ],
          );
        }

        // --- 4. Default Empty State ---
        return const SizedBox.shrink();
      },
    );
  }
}
