import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/auth/conctroller/basic_info_controllers.dart';

class BasicInfoScreen extends StatelessWidget {
  BasicInfoScreen({super.key});
  final controller = Get.put(BasicInfoController());

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: GetBuilder<BasicInfoController>(
          builder: (_) => SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: w * 0.06),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: h * 0.02),

                // Step Indicator (Only 1st step active)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(4, (index) {
                    return Expanded(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 4,
                        decoration: BoxDecoration(
                          color: index == 0 ? Colors.green : Colors.grey[300],
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    );
                  }),
                ),

                SizedBox(height: h * 0.03),
                const Text(
                  "Welcome to Embody!",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Tell us about yourself to personalize your journey.",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                SizedBox(height: h * 0.03),

                _buildLabel("Full Name"),
                _buildTextField(
                  "Enter your full name",
                  controller.nameController,
                ),

                SizedBox(height: h * 0.025),
                _buildLabel("Birthday"),
                _buildDropdown(
                  text: controller.selectedDate.value ?? "Select Date",
                  icon: Icons.calendar_today,
                  onTap: () async {
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime(2000),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) controller.updateDate(picked);
                  },
                ),

                SizedBox(height: h * 0.025),
                _buildLabel("Gender"),
                _buildDropdown(
                  text: controller.selectedGender.value ?? "Select Gender",
                  icon: Icons.person,
                  onTap: () async {
                    String? result = await showModalBottomSheet<String>(
                      context: context,
                      builder: (context) => ListView(
                        shrinkWrap: true,
                        children:
                            [
                              "Male",
                              "Female",
                              "Other",
                              "Prefer not to say",
                            ].map((e) {
                              return ListTile(
                                title: Text(e),
                                onTap: () => Navigator.pop(context, e),
                              );
                            }).toList(),
                      ),
                    );
                    if (result != null) controller.updateGender(result);
                  },
                ),

                SizedBox(height: h * 0.025),
                _buildLabel("Height"),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField("Feet", controller.feetController),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildTextField("Inch", controller.inchController),
                    ),
                  ],
                ),

                SizedBox(height: h * 0.025),
                _buildLabel("Weight"),
                Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: controller.weightController,
                          decoration: const InputDecoration(
                            hintText: "Enter weight",
                            border: InputBorder.none,
                          ),
                          keyboardType: TextInputType.number,
                          onChanged: (_) => controller.update(),
                        ),
                      ),
                      const Text(
                        "KG",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: controller.incrementWeight,
                            child: const Icon(Icons.arrow_drop_up),
                          ),
                          GestureDetector(
                            onTap: controller.decrementWeight,
                            child: const Icon(Icons.arrow_drop_down),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: h * 0.04),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: controller.goToGoalScreen,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          side: BorderSide(color: Colors.grey.shade400),
                        ),
                        child: const Text(
                          "Skip",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: controller.isFormValid
                            ? controller.goToGoalScreen
                            : () {
                                Get.snackbar(
                                  "Incomplete",
                                  "Please fill all fields",
                                  backgroundColor: Colors.red.shade100,
                                );
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text(
                          "Next",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: h * 0.03),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 14,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onChanged: (_) => Get.find<BasicInfoController>().update(),
    );
  }

  Widget _buildDropdown({
    required String text,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text, style: TextStyle(color: Colors.grey[700])),
            Icon(icon, color: Colors.grey[600]),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
    );
  }
}
