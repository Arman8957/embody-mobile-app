import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:table_calendar/table_calendar.dart';

class CustomCalendarWidget extends StatefulWidget {
  const CustomCalendarWidget({super.key});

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
    DateTime(2025, 6, 9): [TaskStatus.empty],
    DateTime(2025, 6, 10): [TaskStatus.ongoing],
    DateTime(2025, 6, 11): [TaskStatus.ongoing, TaskStatus.completed],
    DateTime(2025, 6, 12): [TaskStatus.ongoing],
    DateTime(2025, 6, 13): [TaskStatus.empty],
    DateTime(2025, 6, 14): [TaskStatus.completed, TaskStatus.due],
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
          // Legend
          Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildLegendItem(TaskStatus.completed, 'Completed'),
                _buildLegendItem(TaskStatus.empty, 'Empty'),
                _buildLegendItem(TaskStatus.due, 'Due'),
              ],
            ),
          ),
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
              leftChevronIcon: Icon(
                Icons.chevron_left,
                color: AppColors.textSecondary,
              ),
              rightChevronIcon: Icon(
                Icons.chevron_right,
                color: AppColors.textPrimary,
              ),
              titleTextStyle: getTextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            daysOfWeekStyle: DaysOfWeekStyle(
              weekdayStyle: getTextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
              weekendStyle: getTextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
            ),
            calendarStyle: CalendarStyle(
              weekendTextStyle: getTextStyle(
                fontSize: 14,
                color: AppColors.textPrimary,
              ),
              defaultTextStyle: getTextStyle(
                fontSize: 14,
                color: AppColors.textPrimary,
              ),
              selectedTextStyle: getTextStyle(
                fontSize: 14,
                color: AppColors.textWhite,
              ),
              todayTextStyle: getTextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              outsideDaysVisible: false,
              cellMargin: EdgeInsets.all(2),
              rowDecoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: AppColors.textSecondary.withOpacity(0.2),
                    width: 1,
                  ),
                ),
              ),
            ),
            calendarBuilders: CalendarBuilders<TaskStatus>(
              defaultBuilder: (context, day, focusedDay) {
                final dayTasks = taskData[DateTime(day.year, day.month, day.day)];
                return _buildCalendarDay(day, dayTasks);
              },
              todayBuilder: (context, day, focusedDay) {
                final dayTasks = taskData[DateTime(day.year, day.month, day.day)];
                return _buildCalendarDay(day, dayTasks, isToday: true);
              },
              selectedBuilder: (context, day, focusedDay) {
                final dayTasks = taskData[DateTime(day.year, day.month, day.day)];
                return _buildCalendarDay(day, dayTasks, isSelected: true);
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

  Widget _buildLegendItem(TaskStatus status, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _getTaskColor(status),
          ),
          child: status != TaskStatus.empty 
            ? Icon(
                _getTaskIcon(status),
                size: 8,
                color: Colors.white,
              )
            : null,
        ),
        SizedBox(width: 4),
        Text(
          label,
          style: getTextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildCalendarDay(DateTime day, List<TaskStatus>? statuses, {bool isToday = false, bool isSelected = false}) {
    return Container(
      margin: EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected 
          ? AppColors.primary 
          : isToday 
            ? AppColors.primary.withOpacity(0.2)
            : Colors.transparent,
        border: isToday && !isSelected
          ? Border.all(color: AppColors.primary, width: 1)
          : null,
      ),
      child: Stack(
        children: [
          // Day number
          Center(
            child: Text(
              '${day.day}',
              style: getTextStyle(
                fontSize: 14,
                color: isSelected 
                  ? AppColors.textWhite
                  : isToday
                    ? AppColors.primary
                    : AppColors.textPrimary,
                fontWeight: isToday ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
          // Task indicators
          if (statuses != null && statuses.isNotEmpty)
            Positioned(
              bottom: 2,
              right: 2,
              child: _buildTaskIndicators(statuses),
            ),
        ],
      ),
    );
  }

  Widget _buildTaskIndicators(List<TaskStatus> statuses) {
    if (statuses.length == 1) {
      // Single indicator
      return Container(
        width: 16,
        height: 16,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _getTaskColor(statuses.first),
          border: Border.all(
            color: AppColors.primaryBackground,
            width: 1,
          ),
        ),
        child: statuses.first != TaskStatus.empty 
          ? Icon(
              _getTaskIcon(statuses.first),
              size: 10,
              color: Colors.white,
            )
          : null,
      );
    } else {
      // Multiple indicators - show as small dots
      return Container(
        width: 20,
        height: 16,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: statuses.take(3).map((status) {
            return Container(
              margin: EdgeInsets.only(left: 1),
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _getTaskColor(status),
                border: Border.all(
                  color: AppColors.primaryBackground,
                  width: 0.5,
                ),
              ),
            );
          }).toList(),
        ),
      );
    }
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

  IconData _getTaskIcon(TaskStatus status) {
    switch (status) {
      case TaskStatus.completed:
        return Icons.check;
      case TaskStatus.due:
        return Icons.priority_high;
      case TaskStatus.ongoing:
        return Icons.schedule;
      case TaskStatus.empty:
        return Icons.circle_outlined;
    }
  }
}

enum TaskStatus {
  completed, // Completed task (green with check icon)
  ongoing,   // Ongoing task (orange with schedule icon)
  due,       // Due task (red with priority icon)
  empty,     // Empty task (grey circle)
}

// Usage example
class CalendarScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: AppBar(
        title: Text(
          'Calendar',
          style: getTextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        backgroundColor: AppColors.primaryBackground,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(children: [CustomCalendarWidget()]),
      ),
    );
  }
}