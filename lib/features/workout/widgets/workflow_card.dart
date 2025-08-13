import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';


class WorkflowCard extends StatefulWidget {
  const WorkflowCard({super.key});

  @override
  State<WorkflowCard> createState() => _WorkflowCardState();
}

class _WorkflowCardState extends State<WorkflowCard> {
  List<Map<String, dynamic>> sets = [
    {'km': TextEditingController(), 'time': TextEditingController(), 'completed': false}
  ];

  void addSet() {
    setState(() {
      sets.add({
        'km': TextEditingController(),
        'time': TextEditingController(),
        'completed': false
      });
    });
  }

  void deleteSet(int index) {
    if (sets.length > 1) {
      setState(() {
        sets[index]['km'].dispose();
        sets[index]['time'].dispose();
        sets.removeAt(index);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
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
          ...sets.asMap().entries.map((entry) => _buildSetRow(entry.key, entry.value)),
          _buildTimerButton(),
          _buildAddSetButton(),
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
        Text("TIME", style: getTextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        SvgPicture.asset("assets/icons/right.svg", color: AppColors.greenbutton),
      ],
    );
  }

  Widget _buildSetRow(int index, Map<String, dynamic> setData) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Dismissible(
        key: ValueKey(index),
        direction: DismissDirection.endToStart,
        confirmDismiss: (direction) async {
          if (sets.length <= 1) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Cannot delete the last set')),
            );
            return false;
          }
          return true;
        },
        onDismissed: (direction) => deleteSet(index),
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
              _buildSetNumber(index + 1),
              _buildInput(setData['km']),
              _buildInput(setData['time']),
              _buildCheckbox(setData),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSetNumber(int number) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 48,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text('$number', style: getTextStyle(fontSize: 14, color: AppColors.textPrimary)),
          ),
        ),
        
      ],
    );
  }

  Widget _buildInput(TextEditingController controller) {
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
      ),
    );
  }

  Widget _buildCheckbox(Map<String, dynamic> setData) {
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
   
        borderRadius: BorderRadius.circular(8),
      ),
      child: Checkbox(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: AppColors.textSecondary.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(4)),
        activeColor: AppColors.greenbutton,
        checkColor: AppColors.textWhite,
        value: setData['completed'],
        onChanged: (value) => setState(() => setData['completed'] = value ?? false),
      ),
    );
  }

  Widget _buildTimerButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 32,
        decoration: BoxDecoration(
          color: AppColors.button,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text("0:30:00", style: getTextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
        ),
      ),
    );
  }

  Widget _buildAddSetButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: addSet,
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

  @override
  void dispose() {
    for (var set in sets) {
      set['km'].dispose();
      set['time'].dispose();
    }
    super.dispose();
  }
}