// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';

class Addexercise extends StatefulWidget {
  const Addexercise({super.key});

  @override
  _AddexerciseState createState() => _AddexerciseState();
}

class _AddexerciseState extends State<Addexercise> {
  List<String> selectedExercises = [];
  String searchQuery = '';

  final Map<String, List<String>> muscleGroups = {
    'Chest (Pectorals)': [
      'Barbell Bench Press',
      'Close-Grip Barbell Bench Press',
      'Dumbbell Bench Press',
      'Dumbbell Flyes',
      'Dumbbell Pullover',
    ],
    // You can add more groups
  };

  void toggleSelection(String exercise) {
    setState(() {
      if (selectedExercises.contains(exercise)) {
        selectedExercises.remove(exercise);
      } else {
        selectedExercises.add(exercise);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredExercises = muscleGroups.map((group, exercises) {
      final filtered = exercises
          .where((ex) => ex.toLowerCase().contains(searchQuery.toLowerCase()))
          .toList();
      return MapEntry(group, filtered);
    });

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: Padding(
        padding: const EdgeInsets.only(top: 80, left: 16, right: 16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 48,
                    child: TextField(
                      onChanged: (val) => setState(() => searchQuery = val),
                      decoration: InputDecoration(
                        hintText: 'Dumbbell Flyes',
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: SvgPicture.asset(
                            "assets/icons/search.svg",
                            height: 15,
                            width: 15,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.borderColor),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Container(
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.greenbutton),
                  ),
                  child: IconButton(
                    onPressed: () {}, // Add button functionality if needed
                    icon: Icon(Icons.add),
                    color: AppColors.greenbutton,
                  ),
                ),
              ],
            ),

            SizedBox(height: 16),

            // ✅ Selected Items
            if (selectedExercises.isNotEmpty) ...[
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Selected",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Container(
                      height: 40,
                      width: 60,
                      decoration: BoxDecoration(
                        color: AppColors.greenbutton,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          "Add",
                          style: getTextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryBackground,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: selectedExercises
                    .map(
                      (e) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Checkbox(
                              activeColor: AppColors.checkboxColor,
                              checkColor: AppColors.primaryBackground,
                              focusColor: AppColors.checkboxColor,
                              value: true,
                              onChanged: (value) {},
                            ),
                            Text(e),
                            SizedBox(width: 8),
                            IconButton(
                              icon: Icon(Icons.close),
                              onPressed: () => toggleSelection(e),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
              SizedBox(height: 16),
            ],

            // ▼ Exercise Selection List
            Container(
              height: MediaQuery.of(context).size.height * 0.35,
              alignment: Alignment.topCenter,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.withOpacity(0.3)),
              ),
              padding: EdgeInsets.zero,
              child: ListView(
                padding: EdgeInsets.zero,
                children: filteredExercises.entries.map((entry) {
                  return Theme(
                    data: Theme.of(context).copyWith(
                      dividerColor: Colors.transparent,
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                    ),
                    child: ExpansionTile(
                      tilePadding: EdgeInsets.symmetric(horizontal: 12),
                      iconColor: Colors.black,
                      collapsedIconColor: Colors.black,
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 40, // Specific height
                            color: AppColors.borderColor, // Green background
                            alignment: Alignment.center,
                            child: Text(
                              entry.key, // The text you want to show
                              style: TextStyle(
                                color:
                                    AppColors.textPrimary, // White text color
                                fontSize: 16, // Text size
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Divider(
                              thickness: 1,
                              color: Colors.grey.withOpacity(0.5),
                              height: 10,
                              indent: 0, // Remove any left padding
                              endIndent: 0, // Remove any right padding
                            ),
                          ),
                          // Segment Container with green background
                        ],
                      ),
                      childrenPadding: EdgeInsets.only(bottom: 10),
                      children: entry.value.map((exercise) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                          ),
                          child: ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              exercise,
                              style: TextStyle(fontSize: 14),
                            ),
                            trailing: Icon(
                              selectedExercises.contains(exercise)
                                  ? Icons.check
                                  : Icons.add,
                              color: selectedExercises.contains(exercise)
                                  ? Colors.green
                                  : Colors.black,
                            ),
                            onTap: () => toggleSelection(exercise),
                          ),
                        );
                      }).toList(),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
