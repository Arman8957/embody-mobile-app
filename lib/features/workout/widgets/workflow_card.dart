// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/workflow_controler.dart';


class WorkflowCard extends StatelessWidget {
  final  RxList<Map<String, dynamic>>? set;
  const WorkflowCard({super.key,  this.set});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CreateWorkflowController());
    
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.containercolor,
        border: Border.all(color: AppColors.greenbutton),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          _buildHeader(),
          _buildSetsHeader(),
          Obx(() => Column(
            children: set!.asMap().entries
                .map((entry) => _buildSetRow(entry.key, entry.value, controller, context))
                .toList(),
          )),
          _buildTimerButton(
            controller
          ),

           _buildAddSetButton(click: (){
             controller.addSet();
           }), 
          // _buildAddSetButton(controller),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Barbell Bench Press", style: getTextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
          Icon(Icons.more_horiz, color: AppColors.textPrimary, size: 32),
        ],
      ),
    );
  }

  Widget _buildSetsHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Text("SET", style: getTextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        Text("KM", style: getTextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        Text("DURATION", style: getTextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        SvgPicture.asset("assets/icons/right.svg", color: AppColors.greenbutton),
      ],
    );
  }

  Widget _buildSetRow(int index, Map<String, dynamic> setData, CreateWorkflowController controller, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Dismissible(
        key: ValueKey(index),
        direction: DismissDirection.endToStart,
        confirmDismiss: (direction) async {
          if (!controller.canDeleteSet()) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Cannot delete the last set')),
            );
            return false;
          }
          return true;
        },
        onDismissed: (direction) => controller.deleteSet(index),
        background: Container(
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.centerRight,
          padding: EdgeInsets.only(right: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Icon(Icons.delete, color: Colors.white),
              SizedBox(width: 8),
              Text('Delete', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.containercolor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildSetNumber(setData['model'].setNumber),
              _buildKmInput(setData['distanceKmController']),
              _buildTimeInput(setData, controller, context, index),
              _buildCheckbox(setData, controller, index),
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
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text('$number', style: getTextStyle(fontSize: 14, color: AppColors.textPrimary)),
      ),
    );
  }

  Widget _buildKmInput(TextEditingController controller) {
    return Container(
      width: 50,
      height: 48,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        decoration: InputDecoration(border: InputBorder.none),
        style: getTextStyle(fontSize: 14, color: AppColors.textPrimary),
        keyboardType: TextInputType.number,
      ),
    );
  }

  Widget _buildTimeInput(Map<String, dynamic> setData, CreateWorkflowController controller, BuildContext context, int index) {
    return GestureDetector(
      onTap: (){
        controller.selectTimeDuration(context, index);
      },
      child: Container(
        width: 50,
        height: 48,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Obx(() => Text(
            setData['duration'].value.isEmpty ? '--' : setData['duration'].value,
            style: getTextStyle(fontSize: 14, color: AppColors.textPrimary),
          )),
        ),
      ),
    );
  }

  Widget _buildCheckbox(Map<String, dynamic> setData, CreateWorkflowController controller, int index) {
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Obx(() => Checkbox(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: AppColors.textSecondary.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(4)
        ),
        activeColor: controller.timerSeconds.value == 0 ? AppColors.greenbutton : AppColors.greenbutton,
        checkColor: AppColors.textWhite,
        value: setData['completed'].value,
        onChanged: (value) => controller.toggleCompleted(index),
      )),
    );
  }

  Widget _buildTimerButton(
    CreateWorkflowController controller
  ) {
    return Obx(
     ()=>Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          height: 32,
          decoration: BoxDecoration(
            color: AppColors.button,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: TextButton(
              onPressed: (){
                controller.timerSeconds.value > 0 ? controller.stopTimer() : controller.startTimer(controller.timerSeconds.value);
              },
              child: Text(controller.timerSeconds.value > 0 ?"${ controller.timerSeconds.value.toString()}s" : 'Start', style: getTextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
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
                Text("Add Set", style: getTextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textColor)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}