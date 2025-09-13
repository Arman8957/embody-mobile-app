// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
import 'package:michaelcurranmc/features/workout/widgets/dropdown_card.dart';

class CompleteTask extends StatelessWidget {
  final DateTime? date;
  final Workout? workout;
  CompleteTask({super.key, this.workout, this.date});

  final Workoutcontroller workoutcontroller = Get.find<Workoutcontroller>();

  @override
  Widget build(context) {
    final argDate = (Get.arguments is Map && Get.arguments['date'] is DateTime)
        ? Get.arguments['date'] as DateTime
        : null;
    final selectedDate = (date ?? argDate);

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Colors.black),
          onPressed: Get.back,
        ),
        title: Column(
          children: [
            Text(
              'Completed Workouts',
              style: getTextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              selectedDate != null
                  ? '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}'
                  : '-',
              style: getTextStyle(
                color: Colors.black,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Container(
              alignment: Alignment.center,
              height: 40,
              width: 69,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.greenbutton, width: 1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Done',
                style: getTextStyle(
                  color: AppColors.greenbutton,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Obx(() {
          if (workoutcontroller.isLoading.value) {
            return ListView.separated(
              itemCount: 6,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (_, __) => _shimmerCard(),
            );
          }

          if (selectedDate == null) {
            return Center(
              child: Text(
                'No completed workouts',
                style: getTextStyle(color: AppColors.textSecondary),
              ),
            );
          }

          final filtered = workoutcontroller.workouts.where(
            (it) => _isSameDay(_extractCreatedAt(it), selectedDate),
          ).toList();

          if (filtered.isEmpty) {
            return Center(
              child: Text(
                'No completed workouts',
                style: getTextStyle(color: AppColors.textSecondary),
              ),
            );
          }

          return ListView.separated(
            itemCount: filtered.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final item = filtered[index];
              final title = _titleOf(item);

              return Card(
                elevation: 0.5,
                color: AppColors.primaryBackground,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle, color: Colors.green, size: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: getTextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                        ),
                      ),
                      const Dropdowncard(),
                    ],
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }

  DateTime? _extractCreatedAt(dynamic item) {
    if (item is Workout) {
      final s = item.createdAt.trim();
      return s.isEmpty ? null : DateTime.tryParse(s);
    }
    if (item is Map) {
      final raw = item['created_at'] ?? item['createdAt'];
      if (raw is String && raw.trim().isNotEmpty) return DateTime.tryParse(raw.trim());
    }
    return null;
  }

  bool _isSameDay(DateTime? a, DateTime b) {
    if (a == null) return false;
    final al = a.toLocal();
    final bl = b.toLocal();
    return al.year == bl.year && al.month == bl.month && al.day == bl.day;
  }

  String _titleOf(dynamic item) {
    if (item is Workout) return item.title.isNotEmpty ? item.title : 'Untitled Workout';
    if (item is Map) return (item['title'] ?? 'Untitled Workout').toString();
    return 'Untitled Workout';
  }

  Widget _shimmerCard() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
        child: Row(
          children: [
            Container(width: 24, height: 24, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Container(height: 16, color: Colors.white)),
            const SizedBox(width: 12),
            Container(width: 24, height: 24, color: Colors.white),
          ],
        ),
      ),
    );
  }
}
