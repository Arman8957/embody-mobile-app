import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();
  static const Color logoBg = Color(0xFF57C773);
  static const Color primary = Color(0xFF1E3A5F);
  static const Color secondary = Color(0xFFFEC601);
  static const Color accent = Color(0xFF89A7FF);
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textWhite = Colors.white;
  static const Color backgroundLight = Color(0xFFF9FAFB);
  static const Color primaryBackground = Color(0xFFFFFFFF);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFA726);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF29B6F6);
  static const Color unselected = Color(0xFFA1A1AA);
  static const Color blackText = Color(0xFF27272A);
  static const Color borderColor = Color(0xFFE5E7EB);
  static const Color blackColor = Color(0xFF18181B);
  static const Color cardColor = Color(0xFFEDFCF2);
  static const Color containerColor = Color(0xFFF9FAFB);
  static const Color checkboxColor = Color(0xFF57C773);
  static const Color textColor = Color(0xFF52525B);
}

TextStyle getTextStyle({
  double fontSize = 14.0,
  FontWeight fontWeight = FontWeight.w400,
  double lineHeight = 21.0,
  TextAlign textAlign = TextAlign.center,
  Color color = Colors.black,
}) {
  return GoogleFonts.manrope(
    fontSize: fontSize,
    fontWeight: fontWeight,
    height: lineHeight / fontSize,
    color: color,
  );
}

class CustomCalendarWidget extends StatefulWidget {
  @override
  _CustomCalendarWidgetState createState() => _CustomCalendarWidgetState();
}

class _CustomCalendarWidgetState extends State<CustomCalendarWidget> {
  DateTime _focusedDay = DateTime(2025, 6, 1);
  DateTime? _selectedDay;

  // Define task status for specific days
  Map<DateTime, TaskStatus> taskData = {
    DateTime(2025, 6, 1): TaskStatus.due,
    DateTime(2025, 6, 2): TaskStatus.completed,
    DateTime(2025, 6, 3): TaskStatus.completed,
    DateTime(2025, 6, 4): TaskStatus.completed,
    DateTime(2025, 6, 5): TaskStatus.completed,
    DateTime(2025, 6, 6): TaskStatus.completed,
    DateTime(2025, 6, 7): TaskStatus.completed,
    DateTime(2025, 6, 8): TaskStatus.empty,
    DateTime(2025, 6, 9): TaskStatus.due,
    DateTime(2025, 6, 10): TaskStatus.due,
    DateTime(2025, 6, 11): TaskStatus.due,
    DateTime(2025, 6, 12): TaskStatus.empty,
    DateTime(2025, 6, 13): TaskStatus.empty,
    DateTime(2025, 6, 14): TaskStatus.empty,
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Status Legend
          _buildStatusLegend(),
          SizedBox(height: 16),
          
          // Calendar
          TableCalendar<TaskStatus>(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            
            // Calendar format
            calendarFormat: CalendarFormat.month,
            startingDayOfWeek: StartingDayOfWeek.sunday,
            
            // Header style
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: false,
              leftChevronIcon: Icon(Icons.chevron_left, color: AppColors.blackText),
              rightChevronIcon: Icon(Icons.chevron_right, color: AppColors.blackText),
              titleTextStyle: getTextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.blackText,
              ),
              headerPadding: EdgeInsets.symmetric(vertical: 8),
            ),
            
            // Days of week style
            daysOfWeekStyle: DaysOfWeekStyle(
              weekdayStyle: getTextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
              weekendStyle: getTextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
            
            // // Calendar style
            // calendarStyle: CalendarStyle(
            //   outsideDaysVisible: true,
            //   weekendTextStyle: getTextStyle(
            //     fontSize: 14,
            //     color: AppColors.blackText,
            //   ),
            //   defaultTextStyle: getTextStyle(
            //     fontSize: 14,
            //     color: AppColors.blackText,
            //   ),
            //   outsideTextStyle: getTextStyle(
            //     fontSize: 14,
            //     color: AppColors.textSecondary,
            //   ),
            //   selectedTextStyle: getTextStyle(
            //     fontSize: 14,
            //     color: AppColors.textWhite,
            //   ),
            //   todayTextStyle: getTextStyle(
            //     fontSize: 14,
            //     fontWeight: FontWeight.w600,
            //     color: AppColors.blackText,
            //   ),
              
              // Remove all default decorations so we can use custom ones
              defaultDecoration: BoxDecoration(),
              weekendDecoration: BoxDecoration(),
              outsideDecoration: BoxDecoration(),
              todayDecoration: BoxDecoration(),
              selectedDecoration: BoxDecoration(),
              
              // Ensure proper sizing for circles
              cellMargin: EdgeInsets.all(4),
              cellPadding: EdgeInsets.zero,
              
              // Custom markers
              markersMaxCount: 0, // Disable default markers
              markerDecoration: BoxDecoration(),
              markersAlignment: Alignment.center,
            ),
            
            // Event loader for task status
            eventLoader: (day) {
              TaskStatus? status = taskData[day];
              return status != null ? [status] : [];
            },
            
            // Custom day builder
            calendarBuilders: CalendarBuilders<TaskStatus>(
              defaultBuilder: (context, day, focusedDay) {
                return _buildDayCell(day, false, false);
              },
              todayBuilder: (context, day, focusedDay) {
                return _buildDayCell(day, true, false);
              },
              outsideBuilder: (context, day, focusedDay) {
                return _buildDayCell(day, false, true);
              },
              selectedBuilder: (context, day, focusedDay) {
                return _buildDayCell(day, false, false, isSelected: true);
              },
            ),
            
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            
            onPageChanged: (focusedDay) {
              setState(() {
                _focusedDay = focusedDay;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatusLegend() {
    return Row(
      children: [
        _buildLegendItem(AppColors.success, "Completed"),
        SizedBox(width: 16),
        _buildLegendItem(AppColors.unselected, "Empty"),
        SizedBox(width: 16),
        _buildLegendItem(AppColors.error, "Due"),
        Spacer(),
        Text(
          "Today",
          style: getTextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.blackText,
          ),
        ),
      ],
    );
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 6),
        Text(
          label,
          style: getTextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildDayCell(DateTime day, bool isToday, bool isOutside, {bool isSelected = false}) {
    TaskStatus? status = taskData[day];
    Color backgroundColor = Colors.transparent;
    Color textColor = isOutside ? AppColors.textSecondary : AppColors.blackText;
    Border? border;
    
    // Every date gets a circle container with appropriate color
    if (status == TaskStatus.completed) {
      backgroundColor = AppColors.success;
      textColor = AppColors.textWhite;
    } else if (status == TaskStatus.due) {
      backgroundColor = AppColors.error;
      textColor = AppColors.textWhite;
    } else if (status == TaskStatus.empty) {
      backgroundColor = AppColors.unselected;
      textColor = AppColors.textWhite;
    } else {
      // Default state - transparent background with border for today
      backgroundColor = Colors.transparent;
      textColor = isOutside ? AppColors.textSecondary : AppColors.blackText;
    }
    
    // Handle today highlighting with border
    if (isToday && status == null) {
      border = Border.all(color: AppColors.primary, width: 2);
      textColor = AppColors.blackText;
    }
    
    // Handle selection
    if (isSelected && status == null) {
      backgroundColor = AppColors.primary;
      textColor = AppColors.textWhite;
    }
    
    return Container(
      margin: EdgeInsets.all(2),
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        border: border,
      ),
      child: Center(
        child: Text(
          '${day.day}',
          style: getTextStyle(
            fontSize: 14,
            fontWeight: isToday ? FontWeight.w600 : FontWeight.w400,
            color: textColor,
          ),
        ),
      ),
    );
  }
}

enum TaskStatus {
  completed,
  empty,
  due,
}

// Usage example
class CalendarScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        title: Text(
          'Calendar',
          style: getTextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.blackText,
          ),
        ),
        backgroundColor: AppColors.primaryBackground,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomCalendarWidget(),
          ],
        ),
      ),
    );
  }
}