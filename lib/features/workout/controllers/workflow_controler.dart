import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/workout/models/set_model.dart';

class CreateWorkflowController extends GetxController {
  // Workout data
  RxString workoutTitle = 'Test Workout'.obs;
  RxString workoutDescription = 'Test description'.obs;
  // Timer functionality
  RxInt timerSeconds = 0.obs;
  RxBool isTimerRunning = false.obs;
  Timer? _timer;

  // Exercise data
  RxString exerciseName = 'Test Exercise'.obs;
  RxString exerciseType = 'strength'.obs;

  // Sets data
  RxList<Map<String, dynamic>> sets = <Map<String, dynamic>>[
    // {
    //   'model': SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
    //   'distanceKmController': TextEditingController(),
    //   'duration': ''.obs,
    //   'completed': false.obs,
    // },
  ].obs;

  // void addSet() {
  //   sets.add({
  //     'model': SetCreateModel(
  //       setNumber: sets.length + 1,
  //       distanceKm: 0.0,
  //       duration: '',
  //     ),
  //     'distanceKmController': TextEditingController(),
  //     'duration': ''.obs,
  //     'completed': false.obs,
  //   });
  // }

  // void deleteSet(int index) {
  //   if (sets.length > 1) {
  //     // Dispose the TextEditingController
  //     sets[index]['distanceKmController'].dispose();
  //     // Remove the set
  //     sets.removeAt(index);
  //     // Re-number all remaining sets
  //     sets.refresh();
  //     for (int i = 0; i < sets.length; i++) {
  //       sets[i]['model'] = SetCreateModel(
  //         setNumber: i + 1,
  //         distanceKm: sets[i]['model'].distanceKm,
  //         duration: sets[i]['model'].duration,
  //       );
  //     }
  //     sets.refresh();
  //   }
  // }

  Future<void> selectTimeDuration(BuildContext context, int index) async {
    final timeDuration = await showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(
        MediaQuery.of(context).size.width / 2,
        MediaQuery.of(context).size.height / 2,
        MediaQuery.of(context).size.width / 2,
        MediaQuery.of(context).size.height / 2,
      ),
      items: [
        ...List.generate(
          6,
          (i) => PopupMenuItem<String>(
            value: (i + 1).toString(),
            child: Text((i + 1).toString()),
          ),
        ),
        const PopupMenuItem<String>(value: '20', child: Text('20')),
        const PopupMenuItem<String>(value: '1h', child: Text('1h')),
      ],
    );

    if (timeDuration != null) {
      sets[index]['duration'].value = timeDuration;
    }
    if (timeDuration != null) {
      startTimer(int.parse(timeDuration));
    }
  }
  //Timer Duration functions

 void startTimer(int seconds) {
    if (_timer != null && _timer!.isActive) {
      _timer!.cancel();
    }
    
    timerSeconds.value = seconds;
    isTimerRunning.value = true;
    
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (timerSeconds.value > 0) {
        timerSeconds.value--;
      } else {
        stopTimer();
        // Auto-complete all sets when timer ends
        for (int i = 0; i < sets.length; i++) {
          sets[i]['completed'].value = true;
        }
      }
    });
  }

  void stopTimer() {
    _timer?.cancel();
    isTimerRunning.value = false;
    timerSeconds.value = 0;
  }

  void pauseTimer() {
    _timer?.cancel();
    isTimerRunning.value = false;
  }

  void resumeTimer() {
    if (timerSeconds.value > 0) {
      startTimer(timerSeconds.value);
    }
  }

  void toggleCompleted(int index) {
    sets[index]['completed'].value = !sets[index]['completed'].value;
  }

  bool canDeleteSet() {
    return sets.length > 1;
  }

  @override
  void onClose() {
    for (var set in sets) {
      set['distanceKmController'].dispose();
    }
    super.onClose();
  }
}
