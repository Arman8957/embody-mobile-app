import 'package:flutter/material.dart';

class CustomAddButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;

  const CustomAddButton({
    super.key,
    required this.text,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[300]!, width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
            ),
            Icon(
              Icons.add,
              size: 20,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}

// Demo
void main() => runApp(MaterialApp(
  home: Scaffold(
    backgroundColor: Colors.grey[100],
    body: Center(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomAddButton(
              text: "Powerlifting",
              onTap: () => print("Powerlifting tapped"),
            ),
            SizedBox(height: 16),
            CustomAddButton(
              text: "Cardio Training",
              onTap: () => print("Cardio tapped"),
            ),
            SizedBox(height: 16),
            CustomAddButton(
              text: "Yoga Session",
              onTap: () => print("Yoga tapped"),
            ),
          ],
        ),
      ),
    ),
  ),
  debugShowCheckedModeBanner: false,
));