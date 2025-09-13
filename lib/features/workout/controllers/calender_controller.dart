import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
import 'package:michaelcurranmc/features/workout/screens/complete_task.dart';
import 'package:michaelcurranmc/features/workout/screens/due_task.dart';
import 'package:michaelcurranmc/features/workout/screens/empty_task.dart';
import 'package:michaelcurranmc/features/workout/workout_services/workout_service.dart';

enum TaskStatus { completed, ongoing, due, empty }

extension DayOnly on DateTime {
  DateTime get d => DateTime(year, month, day);
}

class CalendarController extends GetxController {
  final RxMap<DateTime, List<TaskStatus>> taskData = <DateTime, List<TaskStatus>>{}.obs;

  // start focused on "today"
  final Rx<DateTime> focusedDay = DateTime.now().obs;
  final Rxn<DateTime> selectedDay = Rxn<DateTime>();

  final workoutcontroller = Get.put(Workoutcontroller());
  final workoutservice = Get.put(WorkoutService());

  final Future<List<String?>> _initFuture = Future.wait([
    StorageService.userId,
    StorageService.token,
  ]);

  @override
  void onInit() {
    super.onInit();

    // optional: pre-select today; comment out if you don't want it selected
    // selectedDay.value = DateTime.now();

    _recomputeMonth(focusedDay.value);
    ever(workoutcontroller.workouts, (_) => _recomputeMonth(focusedDay.value));
    _fetchWorkoutsOnce();
  }

  Future<void> _fetchWorkoutsOnce() async {
    await Future.delayed(const Duration(milliseconds: 250));
    final initdata = await _initFuture;
    final userId = initdata[0];
    final token = initdata[1];
    if (userId != null && token != null) {
      await workoutcontroller.fetchUserWorkouts(userId, token);
      _recomputeMonth(focusedDay.value);
      debugPrint('✅ Fetched workouts for user $userId');
    }
  }

  bool isSelectedDay(DateTime day) =>
      selectedDay.value != null &&
      selectedDay.value!.year == day.year &&
      selectedDay.value!.month == day.month &&
      selectedDay.value!.day == day.day;

  List<TaskStatus> eventsFor(DateTime day) => taskData[day.d] ?? const [TaskStatus.empty];

  Future<void> onDaySelected(DateTime sel, DateTime foc) async {
    final wasSelected = isSelectedDay(sel);
    if (wasSelected) {
      selectedDay.value = null;
      focusedDay.value = foc;
      return;
    }
    selectedDay.value = sel;
    focusedDay.value = foc;

    final statuses = taskData[sel.d] ?? const [TaskStatus.empty];
    final status = statuses.isNotEmpty ? statuses.first : TaskStatus.empty;
    _openTaskPage(status, sel.d);
  }

  Future<void> onPageChanged(DateTime foc) async {
    focusedDay.value = foc;
    _recomputeMonth(foc);
  }

  void onIndicatorTap(BuildContext context, DateTime cellDay) {
    final wasSelected = isSelectedDay(cellDay);
    if (wasSelected) {
      selectedDay.value = null;
      return;
    }
    selectedDay.value = cellDay;
    focusedDay.value = cellDay;

    final statuses = taskData[cellDay.d] ?? const [TaskStatus.empty];
    final status = statuses.isNotEmpty ? statuses.first : TaskStatus.empty;
    _openTaskPage(status, cellDay.d);
  }

  Color colorFor(TaskStatus status, DateTime? cellDay) {
    if (cellDay != null && isSelectedDay(cellDay)) return AppColors.greenbutton;
    switch (status) {
      case TaskStatus.completed:
        return AppColors.success;
      case TaskStatus.due:
        return AppColors.error;
      case TaskStatus.ongoing:
        return AppColors.orrengecontainer;
      case TaskStatus.empty:
        return Colors.grey.shade400;
    }
  }

  IconData? iconFor(TaskStatus status) {
    switch (status) {
      case TaskStatus.completed:
        return Icons.check;
      case TaskStatus.due:
        return Icons.priority_high;
      case TaskStatus.ongoing:
        return null;
      case TaskStatus.empty:
        return Icons.add;
    }
  }

  void _recomputeMonth(DateTime month) {
    _seedMonth(month);
    _overlayCompletedFromWorkouts(month);
    taskData.refresh();
  }

  void _seedMonth(DateTime month) {
    final first = DateTime(month.year, month.month, 1);
    final last = DateTime(month.year, month.month + 1, 0);
    final map = <DateTime, List<TaskStatus>>{};
    for (int i = 1; i <= last.day; i++) {
      final d = DateTime(first.year, first.month, i).d;
      map[d] = const [TaskStatus.empty];
    }
    taskData.assignAll(map);
  }

  void _overlayCompletedFromWorkouts(DateTime month) {
    if (workoutcontroller.workouts.isEmpty) return;
    final map = Map<DateTime, List<TaskStatus>>.from(taskData);

    for (final item in workoutcontroller.workouts) {
      final dt = _extractCreatedAtAsDate(item);
      if (dt == null) continue;
      final day = dt.toLocal().d;
      if (day.year == month.year && day.month == month.month) {
        map[day] = const [TaskStatus.completed];
      }
    }
    taskData.assignAll(map);
  }

  DateTime? _extractCreatedAtAsDate(dynamic item) {
    if (item is Workout) {
      final s = item.createdAt.toString().trim();
      if (s.isEmpty) return null;
      return DateTime.tryParse(s);
    }
    if (item is Map) {
      final raw = item['created_at'] ?? item['createdAt'];
      if (raw is String && raw.trim().isNotEmpty) return DateTime.tryParse(raw.trim());
    }
    return null;
  }

  void _openTaskPage(TaskStatus status, DateTime date) {
    if (status == TaskStatus.empty) Get.to(() => EmptyTask(selectedDate: date));
    if (status == TaskStatus.completed) Get.to(() => CompleteTask(date: date));
    if (status == TaskStatus.due) Get.to(() => const DueTask());
  }
}
