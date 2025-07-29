import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/common/widgets/coustom_app_bar.dart';
import 'package:michaelcurranmc/features/workout/widgets/custom_calender.dart';

class Workout extends StatelessWidget {
  const Workout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CoustomAppbar(title: "Workout"),
      
      
      body: Column(
      children: [
        _CalendarHeaderWidget(context),
        CustomCalendarWidget(),
      ],
    ));
  }
}
 Widget _CalendarHeaderWidget(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF8F9FA), Color(0xFFE9ECEF)],
        ),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: Offset(0, 2))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Calendar', style: getTextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: Color(0xFF2D3748))),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF48BB78), Color(0xFF38A169)]),
              borderRadius: BorderRadius.circular(8),
              boxShadow: [BoxShadow(color: Color(0xFF38A169).withOpacity(0.3), blurRadius: 8, offset: Offset(0, 2))],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: (){},
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('New', style: getTextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
                      SizedBox(width: 4),
                      Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 18),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

