import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/auth/conctroller/basic_info_controllers.dart';

class BasicInfoScreen extends StatelessWidget {
  BasicInfoScreen({super.key});
  final controller = Get.put(BasicInfoController());

  static const Color pickerBgColor = Color(0xFFF6FCF8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: GetBuilder<BasicInfoController>(
          builder: (_) => LayoutBuilder(
            builder: (context, constraints) {
              final w = constraints.maxWidth;
              final h = constraints.maxHeight;

              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: h * 0.02),
                    // Step Indicator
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

                    SizedBox(height: h * 0.045),
                    const Text(
                      "Tell Us Who You Are",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Manrope',
                        color: Color(0xFF18181B),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Tell us about yourself to personalize your journey.",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Manrope',
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(height: h * 0.03),

                    _buildLabel("Full Name"),
                    _buildTextField(
                      "Enter your full name",
                      controller.nameController,
                      w,
                    ),

                    SizedBox(height: h * 0.020),
                    _buildLabel("Birthday"),
                    _buildDropdown(
                      w,
                      text: controller.selectedDate.value ?? "Select Date",
                      icon: Icons.calendar_today,
                      onTap: () async {
                        DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime(2000),
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                          builder: (context, child) {
                            return Theme(
                              data: Theme.of(context).copyWith(
                                colorScheme: ColorScheme.light(
                                  primary: const Color(0xFF57C773), // header background color
                                  onPrimary: Colors.white, // header text color
                                  onSurface: Colors.black, // body text color
                                ),
                                dialogBackgroundColor: pickerBgColor, // background color
                              ),
                              child: child!,
                            );
                          },
                        );
                        if (picked != null) controller.updateDate(picked);
                      },
                    ),

                    SizedBox(height: h * 0.025),
                    _buildLabel("Gender"),
                    _buildDropdown(
                      w,
                      text: controller.selectedGender.value ?? "Select Gender",
                      icon: Icons.person,
                      onTap: () async {
                        String? result = await showModalBottomSheet<String>(
                          backgroundColor: pickerBgColor,
                          context: context,
                          builder: (context) => Container(
                            color: pickerBgColor,
                            child: ListView(
                              shrinkWrap: true,
                              children: [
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
                          ),
                        );
                        if (result != null) controller.updateGender(result);
                      },
                    ),

                    SizedBox(height: h * 0.020),
                    _buildLabel("Height"),
                    Row(
                      children: [
                        Expanded(
                          child: _buildTextField("Feet", controller.feetController, w / 2 - 4),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _buildTextField("Inch", controller.inchController, w / 2 - 4),
                        ),
                      ],
                    ),

                    SizedBox(height: h * 0.025),
                    _buildLabel("Weight"),
                    _buildWeightField(w, controller),
                    SizedBox(height: h * 0.04),
                    Row(
                      children: [
                        SizedBox(
                          width: w * 0.42,
                          height: 40,
                          child: OutlinedButton(
                            onPressed: controller.goToGoalScreen,
                            style: OutlinedButton.styleFrom(
                              backgroundColor: const Color(0xFFF9FAFB),
                              side: const BorderSide(color: Color(0xFFE5E7EB)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              "Skip",
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'Manrope',
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF18181B),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: w * 0.04),
                        SizedBox(
                          width: w * 0.42,
                          height: 40,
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
                              backgroundColor: const Color(0xFF57C773),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              "Next",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontFamily: 'Manrope',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: h * 0.03),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, TextEditingController controller, double width) {
    return SizedBox(
      height: 48,
      width: width,
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(fontFamily: 'Manrope'),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFD2D6DB)),
          ),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFFD2D6DB)),
          ),
        ),
        onChanged: (_) => Get.find<BasicInfoController>().update(),
      ),
    );
  }

  Widget _buildDropdown(double width, {
    required String text,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        width: width,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFD2D6DB)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text, style: const TextStyle(fontFamily: 'Manrope')),
            Icon(icon, color: Colors.grey[600]),
          ],
        ),
      ),
    );
  }

  Widget _buildWeightField(double width, BasicInfoController controller) {
    return Container(
      height: 48,
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFD2D6DB)),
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
          const SizedBox(width: 4),
          const Text(
            "KG",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'Manrope',
            ),
          ),
          const SizedBox(width: 4),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: controller.incrementWeight,
                child: const Icon(Icons.arrow_drop_up, size: 18),
              ),
              GestureDetector(
                onTap: controller.decrementWeight,
                child: const Icon(Icons.arrow_drop_down, size: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Manrope',
          fontWeight: FontWeight.w500,
          fontSize: 14,
          color: Color(0xFF18181B),
        ),
      ),
    );
  }
}