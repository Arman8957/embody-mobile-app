// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/workflow_controler.dart';
import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';

class WorkflowCard extends StatelessWidget {
  final String exerciseName;
      final workoutcontroller = Get.put(Workoutcontroller());
  final RxList<Map<String, dynamic>>? set;
  final bool isLoading;
   WorkflowCard({super.key, this.set, this.isLoading = false,
    this.exerciseName = '',});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CreateWorkflowController());



    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cardsColor,
        border: Border.all(color: AppColors.buttoncolor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : Column(
                children: [
                  _buildHeader(),
                  // _buildSetsHeader(),
                  Obx(
                    () => Column(
                      children: set!
                          .asMap()
                          .entries
                          .map(
                            (entry) => Padding(
                              padding: const EdgeInsets.only(bottom: 8.0),
                              child: _buildSetRow(
                                entry.key,
                                entry.value,
                                controller,
                                context,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                  _buildTimerButton(controller),
                  _buildAddSetButton(
                    click: () {
                      // controller.addSet();
                    },
                  ),
                  // _buildAddSetButton(controller),
                ],
              ),
      ),
    );
  }

  Widget _buildHeader() {

  
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
           exerciseName,
            style: getTextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          Icon(Icons.more_horiz, color: AppColors.textPrimary, size: 32),
        ],
      ),
    );
  }

  Widget _buildSetRow(
    int index,
    Map<String, dynamic> setData,
    CreateWorkflowController controller,
    BuildContext context,
  ) {
    return Slidable(

      endActionPane: ActionPane(
        extentRatio: 0.3,

        motion: const ScrollMotion(),
        children: [
          SizedBox(width: 8),
          SlidableAction(
            borderRadius: BorderRadius.all(Radius.circular(8)),
            onPressed: (context) {
              if (controller.sets.length > 1) {
                // controller.deleteSet(index);
              } else {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(
                  SnackBar(content: Text('Cannot delete the last set')),
                );
              }
            },
            backgroundColor: Colors.red,
            icon: Icons.delete,
            label: 'Delete',
          ),
          
        ],
      ),
      child: Container(
        // margin: EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: controller.timerSeconds.value == 0? AppColors.greencontainer : null,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  Text(
                    "SET",
                    style: getTextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 6),
                  _buildSetNumber(index + 1),
                ],
              ),
              Column(
                children: [
                  Text(
                    "KM",
                    style: getTextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 6),
                  _buildKmInput(setData['distanceKmController']),
                ],
              ),
              Column(
                children: [
                  Text(
                    "Time",
                    style: getTextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 6),
                  _buildTimeInput(setData, controller, context, index),
                ],
              ),
              Column(
              
                children: [
                  SvgPicture.asset(
                    
                    'assets/icons/right.svg',
                    width: 17,
                    height: 12,
                  ),
                  SizedBox(height: 6),
                  _buildCheckbox(setData, controller, index),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSetNumber(int number) {
    return Container(
      width: 50,
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          '$number',
          style: getTextStyle(fontSize: 14, color: AppColors.textPrimary),
        ),
      ),
    );
  }

  Widget _buildKmInput(TextEditingController controller) {
    return Container(
      width: 50,
      height: 48,
      decoration: BoxDecoration(
             color: AppColors.primaryBackground,
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        decoration: InputDecoration(border: InputBorder.none),
        style: getTextStyle(fontSize: 14, color: AppColors.textPrimary),
        keyboardType: TextInputType.numberWithOptions(decimal: false),
        inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.digitsOnly,
        ],
      ),
    );
  }

  Widget _buildTimeInput(
    Map<String, dynamic> setData,
    CreateWorkflowController controller,
    BuildContext context,
    int index,
  ) {
    return GestureDetector(
      onTap: () {
        controller.selectTimeDuration(context, index);
      },
      child: Container(
        width: 50,
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.primaryBackground,
          border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Obx(
            () => Text(
              setData['duration'].value.isEmpty
                  ? '--'
                  : setData['duration'].value,
              style: getTextStyle(fontSize: 14, color: AppColors.textPrimary),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCheckbox(
    Map<String, dynamic> setData,
    CreateWorkflowController controller,
    int index,
  ) {
    return Container(
      // height: 20,
      // width: 20,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        // border: Border.all(
        //   color: setData['completed'].value
        //       ? AppColors.greenbutton
        //       : AppColors.bordercolor,
        // ),
      ),
      child: Obx(
        () => Checkbox(
          fillColor: MaterialStateProperty.all(controller.timerSeconds.value == 0 ? AppColors.primaryBackground : AppColors.borderColor),
       side: BorderSide.none,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          activeColor: controller.timerSeconds.value == 0
              ? AppColors.primaryBackground
              : AppColors.greenbutton,
          checkColor: controller.timerSeconds.value == 0 ? AppColors.greenbutton : AppColors.primaryBackground,
          value: setData['completed'].value,
          onChanged: (value) => controller.toggleCompleted(index),
        ),
      ),
    );
  }

  Widget _buildTimerButton(CreateWorkflowController controller) {
    return Obx(
      () => Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          height: 32,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.primaryBackground),
            color: AppColors.button,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: TextButton(
              onPressed: () {
                controller.timerSeconds.value > 0
                    ? controller.stopTimer()
                    : controller.startTimer(controller.timerSeconds.value);
              },
              child: Text(
                controller.timerSeconds.value > 0
                    ? "${controller.timerSeconds.value.toString()}s"
                    : 'Start',
                style: getTextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAddSetButton({VoidCallback? click}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: click,
        child: Container(
          height: 32,
          decoration: BoxDecoration(
            color: AppColors.primaryBackground,
            border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add, color: AppColors.textSecondary, size: 18),
                const SizedBox(width: 8),
                Text(
                  "Add Set",
                  style: getTextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
