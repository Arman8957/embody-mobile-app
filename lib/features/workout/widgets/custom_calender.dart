import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();
  static const Color primaryBackground = Color(0xFFFFFFFF);
  static const Color success = Color(0xFF4CAF50); // Completed
  static const Color error = Color(0xFFF44336);   // Due
  static const Color warning = Color(0xFFFFA726); // Ongoing
  static const Color unselected = Color(0xFFB0B0B0); // Empty
  static const Color textPrimary = Color(0xFF212121);
  static const Color textWhite = Colors.white;
}

// TextStyle getTextStyle({
//   double fontSize = 14.0,
//   FontWeight fontWeight = FontWeight.w400,
//   Color color = Colors.black,
// }) {
//   return GoogleFonts.manrope(
//     fontSize: fontSize,
//     fontWeight: fontWeight,
//     color: color,
//   );
// }

class CustomCalendarWidget extends StatefulWidget {
  @override
  _CustomCalendarWidgetState createState() => _CustomCalendarWidgetState();
}

class _CustomCalendarWidgetState extends State<CustomCalendarWidget> {
  DateTime _focusedDay = DateTime(2025, 6, 1);
  DateTime? _selectedDay;

  // Define task status for specific days
  Map<DateTime, List<TaskStatus>> taskData = {
    DateTime(2025, 6, 1): [TaskStatus.due],
    DateTime(2025, 6, 2): [TaskStatus.completed, TaskStatus.ongoing],
    DateTime(2025, 6, 3): [TaskStatus.due, TaskStatus.completed],
    DateTime(2025, 6, 4): [TaskStatus.completed],
    DateTime(2025, 6, 5): [TaskStatus.ongoing],
    DateTime(2025, 6, 6): [TaskStatus.due, TaskStatus.ongoing],
    DateTime(2025, 6, 7): [TaskStatus.empty],
    DateTime(2025, 6, 8): [TaskStatus.due],
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          TableCalendar<TaskStatus>(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            calendarFormat: CalendarFormat.month,
            startingDayOfWeek: StartingDayOfWeek.sunday,
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: false,
              leftChevronIcon: Icon(Icons.chevron_left, color: AppColors.textPrimary),
              rightChevronIcon: Icon(Icons.chevron_right, color: AppColors.textPrimary),
              titleTextStyle: getTextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
            ),
            daysOfWeekStyle: DaysOfWeekStyle(
              weekdayStyle: getTextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
              weekendStyle: getTextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
            ),
            calendarStyle: CalendarStyle(
              weekendTextStyle: getTextStyle(fontSize: 14, color: AppColors.textPrimary),
              defaultTextStyle: getTextStyle(fontSize: 14, color: AppColors.textPrimary),
              selectedTextStyle: getTextStyle(fontSize: 14, color: AppColors.textWhite),
              todayTextStyle: getTextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
              outsideDaysVisible: false,
              cellMargin: EdgeInsets.all(4),
              markersMaxCount: 3, // Max circles for multiple tasks
            ),
            eventLoader: (day) {
              return taskData[day] ?? [];
            },
            calendarBuilders: CalendarBuilders<TaskStatus>(
              markerBuilder: (context, day, events) {
                return events.isNotEmpty
                    ? Positioned(
                        bottom: 2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: events.map((event) {
                            return Container(
                              margin: EdgeInsets.only(left: 4),
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _getTaskColor(event),
                              ),
                            );
                          }).toList(),
                        ),
                      )
                    : SizedBox.shrink();
              },
            ),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            onPageChanged: (focusedDay) {
              setState(() {
                _focusedDay = focusedDay;
              });
            },
          ),
        ],
      ),
    );
  }

  Color _getTaskColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.completed:
        return AppColors.success;
      case TaskStatus.due:
        return AppColors.error;
      case TaskStatus.ongoing:
        return AppColors.warning;
      case TaskStatus.empty:
        return AppColors.unselected;
    }
  }
}

enum TaskStatus {
  completed, // Completed task (green)
  ongoing,   // Ongoing task (orange)
  due,       // Due task (red)
  empty,     // Empty task (grey)
}

// Usage example
class CalendarScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: AppBar(
        title: Text('Calendar', style: getTextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
        backgroundColor: AppColors.primaryBackground,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomCalendarWidget(),
          ],
        ),
      ),
    );
  }
}
