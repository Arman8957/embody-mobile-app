import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BasicInfoScreen extends StatefulWidget {
  const BasicInfoScreen({super.key});

  @override
  State<BasicInfoScreen> createState() => _BasicInfoScreenState();
}

class _BasicInfoScreenState extends State<BasicInfoScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController feetController = TextEditingController();
  final TextEditingController inchController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  String? selectedDate;
  String? selectedGender;

  void _increaseWeight() {
    final weight = int.tryParse(weightController.text) ?? 0;
    weightController.text = (weight + 1).toString();
    setState(() {});
  }

  void _decreaseWeight() {
    final weight = int.tryParse(weightController.text) ?? 0;
    if (weight > 0) {
      weightController.text = (weight - 1).toString();
    }
    setState(() {});
  }

  bool _isFormValid() {
    return nameController.text.isNotEmpty &&
        selectedDate != null &&
        selectedGender != null &&
        feetController.text.isNotEmpty &&
        inchController.text.isNotEmpty &&
        weightController.text.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: w * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: h * 0.015),
              const Text(
                "Step 1 of 4: Basic Information",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              SizedBox(height: h * 0.015),

              /// ✅ Step Indicator: সব information দিলে green হবে
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(4, (index) {
                  final active = index == 0 && _isFormValid();
                  return Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 8,
                      decoration: BoxDecoration(
                        color: active ? Colors.green : Colors.grey[300],
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  );
                }),
              ),
              SizedBox(height: h * 0.03),

              const Text(
                "Tell Us Who You Are",
                style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
              ),
              SizedBox(height: h * 0.03),

              const Text("Full Name"),
              SizedBox(height: 6),
              _buildTextField("Enter your full name", nameController),

              SizedBox(height: h * 0.025),

              const Text("Birthday"),
              SizedBox(height: 6),
              _buildDropdown(
                text: selectedDate ?? "Select Date",
                icon: Icons.calendar_today,
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                    initialDate: DateTime(2000),
                  );
                  if (pickedDate != null) {
                    setState(() {
                      selectedDate =
                          "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                    });
                  }
                },
              ),

              SizedBox(height: h * 0.025),

              const Text("Gender"),
              SizedBox(height: 6),
              _buildDropdown(
                text: selectedGender ?? "Select Gender",
                icon: Icons.person,
                onTap: () async {
                  final result = await showModalBottomSheet<String>(
                    context: context,
                    builder: (context) => ListView(
                      shrinkWrap: true,
                      children: ["Male", "Female", "Non-binary", "Prefer not to say"]
                          .map((e) => ListTile(
                                title: Text(e),
                                onTap: () => Navigator.pop(context, e),
                              ))
                          .toList(),
                    ),
                  );
                  if (result != null) {
                    setState(() {
                      selectedGender = result;
                    });
                  }
                },
              ),

              SizedBox(height: h * 0.025),

              const Text("Height"),
              SizedBox(height: 6),
              Row(
                children: [
                  Expanded(child: _buildTextField("Feet", feetController)),
                  SizedBox(width: w * 0.03),
                  Expanded(child: _buildTextField("Inch", inchController)),
                ],
              ),

              SizedBox(height: h * 0.025),

              const Text("Weight"),
              SizedBox(height: 6),

              /// ✅ Compact weight input + KG + icons
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                height: 50,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: weightController,
                        decoration: const InputDecoration(
                          hintText: "Type weight",
                          border: InputBorder.none,
                        ),
                        keyboardType: TextInputType.number,
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text("KG", style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(width: 4),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: _increaseWeight,
                          child: const Icon(Icons.arrow_drop_up, size: 24),
                        ),
                        GestureDetector(
                          onTap: _decreaseWeight,
                          child: const Icon(Icons.arrow_drop_down, size: 24),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: h * 0.04),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.grey),
                      padding: EdgeInsets.symmetric(
                          horizontal: w * 0.12, vertical: 15),
                    ),
                    child: const Text("Skip"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (_isFormValid()) {
                        Get.snackbar("Success", "Form submitted!");
                      } else {
                        Get.snackbar("Incomplete", "Please fill all fields");
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: EdgeInsets.symmetric(
                          horizontal: w * 0.12, vertical: 15),
                    ),
                    child: const Text(
                      "Next",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),

              SizedBox(height: h * 0.02),
            ],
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
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onChanged: (_) => setState(() {}),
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
        padding: const EdgeInsets.symmetric(horizontal: 12),
        height: 50,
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
}
