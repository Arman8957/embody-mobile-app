import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomDropdown extends StatelessWidget {
  // Create a ValueNotifier to handle state without using setState
  final ValueNotifier<String> _selectedValue = ValueNotifier<String>("Anyone");

  CustomDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150, // You can adjust this width based on your requirement
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 8,right: 8),
        child: ValueListenableBuilder<String>(
          valueListenable: _selectedValue, // Listen to changes
          builder: (context, selectedValue, child) {
            return DropdownButton<String>(
              value: selectedValue, // Bind value here
              isExpanded: true, // Ensure the dropdown button stretches across the container
              icon: Icon(Icons.arrow_drop_down), // Down arrow
              iconSize: 24, // Adjust the size of the dropdown arrow
              style: TextStyle(
                color: Colors.grey.shade700, // Text color
                fontSize: 16, // Text size
              ),
              underline: SizedBox(), // Remove the default underline
              items: <String>["Anyone", "Public", "Private"].map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  _selectedValue.value = newValue; // Update the value without using setState
                }
              },
            );
          },
        ),
      ),
    );
  }
}
