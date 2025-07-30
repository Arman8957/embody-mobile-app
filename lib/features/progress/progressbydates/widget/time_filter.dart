import 'package:flutter/material.dart';

class TimeFilter extends StatelessWidget {
  final String selected;
  final Function(String)? onTap;

  const TimeFilter({
    super.key,
    this.selected = "1M",
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final options = ["1M", "3M", "1Y", "All"];

    return Container(
      width: 186,
      height: 52,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF6FCF8),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFDEF7E4)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: options.map((e) {
          final isSelected = e == selected;
          return Expanded(
            child: InkWell(
              onTap: () => onTap?.call(e),
              borderRadius: BorderRadius.circular(4),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 6),
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(4),
                ),
                alignment: Alignment.center,
                child: Text(
                  e,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.green : Colors.grey,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
