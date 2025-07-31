// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/workoutcontroller.dart';

class AddExercise extends StatelessWidget {
  const AddExercise({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the controller using GetX
    final Workoutcontroller controller = Get.put(Workoutcontroller());

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: Padding(
        padding: const EdgeInsets.only(top: 80, left: 16, right: 16),
        child: Column(
          children: [
            // Search bar and Add button
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: TextField(
                      onChanged: controller.updateSearchQuery,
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
            Obx(() {
              return controller.selectedExercises.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.only(left: 16, right: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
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
                          SizedBox(height: 8),
                          Column(
                            children: controller.selectedExercises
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Checkbox(
                                          activeColor: AppColors.checkboxColor,
                                          checkColor:
                                              AppColors.primaryBackground,
                                          focusColor: AppColors.checkboxColor,
                                          value: true,
                                          onChanged: (value) {},
                                        ),
                                        Text(e),
                                        SizedBox(width: 8),
                                        IconButton(
                                          icon: Icon(Icons.close),
                                          onPressed: () =>
                                              controller.toggleSelection(e),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                          SizedBox(height: 16),
                        ],
                      ),
                    )
                  : Container();
            }),

            // ▼ Exercise Selection List
            Expanded(
              child: Obx(() {
                final filteredExercises = controller.filteredExercises;

                return Container(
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
                                height: 40,
                                color: AppColors.borderColor,
                                alignment: Alignment.center,
                                child: Text(
                                  entry.key,
                                  style: TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Divider(
                                  thickness: 1,
                                  color: Colors.grey.withOpacity(0.5),
                                  height: 10,
                                ),
                              ),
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
                                  controller.selectedExercises.contains(
                                        exercise,
                                      )
                                      ? Icons.check
                                      : Icons.add,
                                  color:
                                      controller.selectedExercises.contains(
                                        exercise,
                                      )
                                      ? Colors.green
                                      : Colors.black,
                                ),
                                onTap: () =>
                                    controller.toggleSelection(exercise),
                              ),
                            );
                          }).toList(),
                        ),
                      );
                    }).toList(),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
