import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:michaelcurranmc/features/workout/screens/workout_summery.dart';

class CongratulationsDialog extends StatefulWidget {
  const CongratulationsDialog({super.key});

  @override
  _CongratulationsDialogState createState() => _CongratulationsDialogState();
}

class _CongratulationsDialogState extends State<CongratulationsDialog>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale, _trophy, _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: Duration(seconds: 1), vsync: this);
    _scale = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    _trophy = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Interval(0.2, 0.7, curve: Curves.bounceOut))
    );
    _fade = CurvedAnimation(parent: _controller, curve: Interval(0.5, 1));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black54,
      child: Center(
        child: ScaleTransition(
          scale: _scale,
          child: Container(
            width: 300,
            margin: EdgeInsets.all(24),
            padding: EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ScaleTransition(
                  scale: _trophy,
                  child: Icon(Icons.emoji_events, size: 80, color: Color(0xFFEF4444)),
                ),
                SizedBox(height: 24),
                FadeTransition(
                  opacity: _fade,
                  child: Column(
                    children: [
                      Text(
                        'Congratulations!',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Color(0xFF2D3142)),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Pushing limits and setting new standards. Awesome PB!',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Color(0xFF6B7280), height: 1.4),
                      ),
                      SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () => Get.to(WorkoutSummaryScreen()),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF4ADE80),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: Text('Ok', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void showCongratulationsDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => CongratulationsDialog(),
  );
}

