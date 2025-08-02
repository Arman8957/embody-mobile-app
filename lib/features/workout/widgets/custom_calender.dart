// ignore_for_file: library_private_types_in_public_api, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/screens/complete_task.dart';
import 'package:michaelcurranmc/features/workout/screens/due_task.dart';
import 'package:michaelcurranmc/features/workout/screens/empty_task.dart';
import 'package:table_calendar/table_calendar.dart';

enum TaskStatus { completed, ongoing, due, empty }

class CustomCalendarWidget extends StatefulWidget {
  const CustomCalendarWidget({super.key});

  @override
  _CustomCalendarWidgetState createState() => _CustomCalendarWidgetState();
}

class _CustomCalendarWidgetState extends State<CustomCalendarWidget> {
  DateTime _focusedDay = DateTime(2025, 6, 1);
  DateTime? _selectedDay;


  final Map<DateTime, List<TaskStatus>> taskData = {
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
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppColors.primaryBackground),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [_buildLegend()],
          ),
          SingleChildScrollView(
            physics: NeverScrollableScrollPhysics(),
            child: TableCalendar<TaskStatus>(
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
              eventLoader: (day) => taskData[day] ?? [],
              calendarBuilders: CalendarBuilders<TaskStatus>(
                defaultBuilder: (context, day, focusedDay) =>
                    _buildDay(day, false, false),
                todayBuilder: (context, day, focusedDay) =>
                    _buildDay(day, true, false),
                selectedBuilder: (context, day, focusedDay) =>
                    _buildDay(day, false, true),
              ),
              onDaySelected: (selectedDay, focusedDay) => setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              }),
              onPageChanged: (focusedDay) =>
                  setState(() => _focusedDay = focusedDay),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegend() => Padding(
    padding: EdgeInsets.only(bottom: 16),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _legendItem(TaskStatus.completed, 'Completed'),
        SizedBox(width: 8),
        _legendItem(TaskStatus.empty, 'Empty'),
        SizedBox(width: 8),
        _legendItem(TaskStatus.due, 'Due'),
      ],
    ),
  );

  Widget _legendItem(TaskStatus status, String label) => Row(
    children: [
      Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _getColor(status),
        ),
        child: status != TaskStatus.empty
            ? Icon(_getIcon(status), size: 8, color: Colors.white)
            : null,
      ),
      SizedBox(width: 4),
      Text(
        label,
        style: getTextStyle(fontSize: 12, color: AppColors.textSecondary),
      ),
    ],
  );

  Widget _buildDay(DateTime day, bool isToday, bool isSelected) {
    final tasks = taskData[DateTime(day.year, day.month, day.day)];
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
      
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
        ),
        SizedBox(height: 4),
        _buildIndicators(tasks ?? []),
      ],
    );
  }

  Widget _buildIndicators(List<TaskStatus> tasks) => tasks.length == 1
      ? InkWell(
        onTap: (){
          if(tasks.first == TaskStatus.empty){
          Get.to(EmptyTask());
          }
           if(tasks.first == TaskStatus.completed){
          Get.to(CompleteTask());
          }
           if(tasks.first == TaskStatus.due){
          Get.to(DueTask());
          }
        },
        child: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _getColor(tasks.first),
              border: Border.all(color: AppColors.primaryBackground, width: 1),
            ),
            child: tasks.first != TaskStatus.empty
                ? Icon(_getIcon(tasks.first), size: 10, color: Colors.white)
                : null,
          ),
      )
      : SizedBox(
          width: 20,
          height: 16,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: tasks
                .take(3)
                .map(
                  (task) => Container(
                    margin: EdgeInsets.only(left: 1),
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _getColor(task),
                      border: Border.all(
                        color: AppColors.primaryBackground,
                        width: 0.5,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        );

  Color _getColor(TaskStatus status) {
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

  IconData _getIcon(TaskStatus status) {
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
