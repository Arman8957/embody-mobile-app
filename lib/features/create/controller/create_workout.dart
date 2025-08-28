import 'package:flutter/material.dart';

class CreateWorkout extends StatelessWidget {
  const CreateWorkout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Workout')),
      body: const Center(child: Text('This is the Create Workout screen.')),
    );
  }
}
