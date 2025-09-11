
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/workout/controllers/calender_controller.dart';
import 'package:table_calendar/table_calendar.dart';

// Your app imports
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/screens/complete_task.dart';
import 'package:michaelcurranmc/features/workout/screens/due_task.dart';
import 'package:michaelcurranmc/features/workout/screens/empty_task.dart';

class CustomCalendarWidget extends StatefulWidget {
  const CustomCalendarWidget({super.key});

  @override
  State<CustomCalendarWidget> createState() => _CustomCalendarWidgetState();
}

class _CustomCalendarWidgetState extends State<CustomCalendarWidget> {
  late final CalendarController _ctrl;

  // Keep your original initial month
  DateTime _focusedDay = DateTime(2025, 6, 1);
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _ctrl = Get.put(CalendarController(), permanent: true);
    _ctrl.fetchTasksForMonth(_focusedDay);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppColors.primaryBackground),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [_buildLegend()],
          ),

          /// IMPORTANT:
          /// Read Rx values synchronously *inside* Obx, then pass a plain snapshot to builders.
          Obx(() {
            final Map<DateTime, List<TaskStatus>> mapSnapshot =
                Map<DateTime, List<TaskStatus>>.from(_ctrl.taskData);

            return TableCalendar<TaskStatus>(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              calendarFormat: CalendarFormat.month,
              startingDayOfWeek: StartingDayOfWeek.sunday,

              headerStyle: HeaderStyle(
                
                formatButtonVisible: false,
                titleCentered: false,
                leftChevronIcon: Icon(Icons.chevron_left, color: AppColors.textSecondary),
                rightChevronIcon: Icon(Icons.chevron_right, color: AppColors.textPrimary),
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
                markersMaxCount: 0,
                canMarkersOverflow: false,
                selectedDecoration: BoxDecoration(),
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
                cellMargin: const EdgeInsets.all(2),
                rowDecoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.textSecondary.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                ),
              ),

              // Every date has at least [TaskStatus.empty]
              eventLoader: (day) => mapSnapshot[_d(day)] ?? [TaskStatus.empty],

              calendarBuilders: CalendarBuilders<TaskStatus>(
                defaultBuilder:  (context, day, _) => _buildDay(day, false, false, mapSnapshot),
                todayBuilder:    (context, day, _) => _buildDay(day, true,  false, mapSnapshot),
                selectedBuilder: (context, day, _) => _buildDay(day, false, true,  mapSnapshot),
              ),

              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              },

              onPageChanged: (focusedDay) async {
                setState(() => _focusedDay = focusedDay);
                await _ctrl.fetchTasksForMonth(focusedDay);
              },
            );
          }),
        ],
      ),
    );
  }

  // ---- Design-preserving pieces ----

  Widget _buildLegend() => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _legendItem(TaskStatus.completed, 'Completed'),
            const SizedBox(width: 8),
            _legendItem(TaskStatus.empty, 'Empty'),
            const SizedBox(width: 8),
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
          const SizedBox(width: 4),
          Text(
            label,
            style: getTextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
        ],
      );

// custom_calendar_widget.dart (UI part updated)

  Widget _buildDay(
    DateTime day,
    bool isToday,
    bool isSelected,
    Map<DateTime, List<TaskStatus>> mapSnapshot,
  ) {
    final tasks = mapSnapshot[_d(day)] ?? [TaskStatus.empty];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            '${day.day}',
            style: getTextStyle(
              fontSize: 16,
              color: isSelected
                  ? AppColors.greenbutton
                  : isToday
                      ? AppColors.primary
                      : AppColors.textPrimary,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.normal,
            ),
          ),
        ),
        const SizedBox(height: 4),
        _buildIndicator(tasks),
      ],
    );
  }


  /// Always render one small circular button.
  /// - Default: `empty` (taps -> EmptyTask)
  /// - If API provided statuses, we use `tasks.first` to decide the icon/color/action.
  Widget _buildIndicator(List<TaskStatus> tasks) {
    final TaskStatus status = tasks.isNotEmpty ? tasks.first : TaskStatus.empty;

    return InkWell(
      onTap: () {
        if (status == TaskStatus.empty) Get.to(() => EmptyTask());
        if (status == TaskStatus.completed) Get.to(() => CompleteTask());
        if (status == TaskStatus.due) Get.to(() => DueTask());
        // Ongoing: left as no-op since no target screen was specified
      },
      child: Container(
        width: 16,
        height: 16,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _getColor(status),
          border: Border.all(color: AppColors.primaryBackground, width: 1),
        ),
        child: Icon(_getIcon(status), size: 12, color: Colors.white),
      ),
    );
  }

  // ---- Helpers ----
  DateTime _d(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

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
        return Icons.add;
    }
  }
}
