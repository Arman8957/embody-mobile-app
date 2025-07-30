import 'package:flutter/material.dart';

class WeekMonthToggle extends StatelessWidget {
  final bool isWeekSelected;
  final void Function(bool)? onToggle;

  const WeekMonthToggle({
    super.key,
    this.isWeekSelected = true,
    this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => onToggle?.call(true),
              child: Column(
                children: [
                  Text(
                    "Week",
                    style: TextStyle(
                      color: isWeekSelected ? Colors.green : Colors.black54,
                      fontWeight: isWeekSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Divider(
                    thickness: 2,
                    color: isWeekSelected ? Colors.green : Colors.transparent,
                    height: 0,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => onToggle?.call(false),
              child: Column(
                children: [
                  Text(
                    "Month",
                    style: TextStyle(
                      color: isWeekSelected ? Colors.black54 : Colors.green,
                      fontWeight: isWeekSelected ? FontWeight.normal : FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Divider(
                    thickness: 2,
                    color: isWeekSelected ? Colors.transparent : Colors.green,
                    height: 0,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
