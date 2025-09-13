// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';

import 'package:michaelcurranmc/features/workout/controllers/calender_controller.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';

class CustomCalendarWidget extends StatelessWidget {
  CustomCalendarWidget({super.key});

  final CalendarController _ctrl = Get.put(CalendarController(), permanent: true);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppColors.primaryBackground),
      child: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.start, children: [_buildLegend()]),
          Obx(() {
            final mapSnapshot = Map<DateTime, List<TaskStatus>>.from(_ctrl.taskData);
            return TableCalendar<TaskStatus>(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: _ctrl.focusedDay.value,
              selectedDayPredicate: _ctrl.isSelectedDay,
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
                selectedDecoration: const BoxDecoration(),
                weekendTextStyle: getTextStyle(fontSize: 14, color: AppColors.textPrimary),
                defaultTextStyle: getTextStyle(fontSize: 14, color: AppColors.textPrimary),
                selectedTextStyle: getTextStyle(fontSize: 14, color: AppColors.textWhite),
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
              eventLoader: (day) => mapSnapshot[day.d] ?? [TaskStatus.empty],
              calendarBuilders: CalendarBuilders<TaskStatus>(
                defaultBuilder:  (context, day, _) => _buildDay(context, day, false, false, mapSnapshot),
                todayBuilder:    (context, day, _) => _buildDay(context, day, true,  false, mapSnapshot),
                selectedBuilder: (context, day, _) => _buildDay(context, day, false, true,  mapSnapshot),
              ),
              onDaySelected: _ctrl.onDaySelected,
              onPageChanged: _ctrl.onPageChanged,
            );
          }),
        ],
      ),
    );
  }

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
              color: _ctrl.colorFor(status, null),
            ),
            child: status != TaskStatus.empty
                ? Icon(_ctrl.iconFor(status), size: 8, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 4),
          Text(label, style: getTextStyle(fontSize: 12, color: AppColors.textSecondary)),
        ],
      );

  Widget _buildDay(
    BuildContext context,
    DateTime day,
    bool isToday,
    bool isSelected,
    Map<DateTime, List<TaskStatus>> mapSnapshot,
  ) {
    final tasks = mapSnapshot[day.d] ?? [TaskStatus.empty];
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
        _buildIndicator(context, day, tasks),
      ],
    );
  }

  Widget _buildIndicator(BuildContext context, DateTime cellDay, List<TaskStatus> tasks) {
    final status = tasks.isNotEmpty ? tasks.first : TaskStatus.empty;
    return InkWell(
      onTap: () => _ctrl.onIndicatorTap(context, cellDay),
      child: Container(
        width: 16,
        height: 16,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _ctrl.colorFor(status, cellDay),
          border: Border.all(color: AppColors.primaryBackground, width: 1),
        ),
        child: Icon(_ctrl.iconFor(status), size: 12, color: Colors.white),
      ),
    );
  }
}
