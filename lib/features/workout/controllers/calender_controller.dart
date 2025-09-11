// calendar_controller.dart
// GetX controller for the calendar state & API wiring.

import 'package:get/get.dart';

/// ---- MODEL ----
enum TaskStatus { completed, ongoing, due, empty }

extension DayOnly on DateTime {
  DateTime get d => DateTime(year, month, day);
}

class CalendarController extends GetxController {
  /// Tasks keyed by date-only DateTime
  final RxMap<DateTime, List<TaskStatus>> taskData =
      <DateTime, List<TaskStatus>>{}.obs;

  /// Seed all days of a given month with [TaskStatus.empty] so every date has a dot.
  void seedMonth(DateTime month) {
    final first = DateTime(month.year, month.month, 1);
    final last = DateTime(month.year, month.month + 1, 0);

    final map = Map<DateTime, List<TaskStatus>>.from(taskData);

    for (int i = 1; i <= last.day; i++) {
      final d = DateTime(first.year, first.month, i).d;
      map[d] = map[d] ?? [TaskStatus.empty];
    }
    taskData.assignAll(map);
  }

  /// Helper to overwrite specific dates with statuses (e.g. from API)
  void setStatuses(Map<DateTime, List<TaskStatus>> updates) {
    final map = Map<DateTime, List<TaskStatus>>.from(taskData);
    for (final e in updates.entries) {
      map[e.key.d] = e.value;
    }
    taskData.assignAll(map);
  }

  /// Public method you can call from your repository result.
  /// Example payload mapping:
  /// {
  ///   "2025-06-02": ["completed","ongoing"],
  ///   "2025-06-03": ["due"]
  /// }
  void setFromApi(Map<String, List<String>> apiData) {
    final map = <DateTime, List<TaskStatus>>{};
    for (final entry in apiData.entries) {
      // Parse "yyyy-mm-dd"
      final parts = entry.key.split('-');
      if (parts.length == 3) {
        final y = int.tryParse(parts[0]);
        final m = int.tryParse(parts[1]);
        final d = int.tryParse(parts[2]);
        if (y != null && m != null && d != null) {
          final date = DateTime(y, m, d).d;
          map[date] = entry.value
              .map(_parseStatusSafe)
              .whereType<TaskStatus>()
              .toList();
        }
      }
    }
    setStatuses(map);
  }

  /// Simulated API — replace with real call.
  Future<void> fetchTasksForMonth(DateTime month) async {
    // Make sure *every day* in the month has `empty` first
    seedMonth(month);

    // TODO: replace with your real repository/service call.
    await Future.delayed(const Duration(milliseconds: 250));

    // Dummy overrides for demonstration
    final dummy = <DateTime, List<TaskStatus>>{
      DateTime(month.year, month.month, 1).d: [TaskStatus.due],
      DateTime(month.year, month.month, 2).d: [TaskStatus.completed, TaskStatus.ongoing],
      DateTime(month.year, month.month, 3).d: [TaskStatus.due, TaskStatus.completed],
      DateTime(month.year, month.month, 4).d: [TaskStatus.completed],
      DateTime(month.year, month.month, 5).d: [TaskStatus.ongoing],
      DateTime(month.year, month.month, 6).d: [TaskStatus.due, TaskStatus.ongoing],
      DateTime(month.year, month.month, 7).d: [TaskStatus.empty],
      DateTime(month.year, month.month, 8).d: [TaskStatus.due],
      DateTime(month.year, month.month, 9).d: [TaskStatus.empty],
      DateTime(month.year, month.month, 10).d: [TaskStatus.ongoing],
      DateTime(month.year, month.month, 11).d: [TaskStatus.ongoing, TaskStatus.completed],
      DateTime(month.year, month.month, 12).d: [TaskStatus.ongoing],
      DateTime(month.year, month.month, 13).d: [TaskStatus.empty],
      DateTime(month.year, month.month, 14).d: [TaskStatus.completed, TaskStatus.due],
    };

    setStatuses(dummy);
  }

  /// Safely parse a string to TaskStatus; returns null if not matched.
  TaskStatus? _parseStatusSafe(String s) {
    switch (s.toLowerCase()) {
      case 'completed':
        return TaskStatus.completed;
      case 'ongoing':
        return TaskStatus.ongoing;
      case 'due':
        return TaskStatus.due;
      case 'empty':
        return TaskStatus.empty;
      default:
        return null;
    }
  }
}
