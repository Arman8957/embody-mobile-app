// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SavePlanDialog extends StatefulWidget {
  const SavePlanDialog({super.key});

  @override
  _SavePlanDialogState createState() => _SavePlanDialogState();
}

class _SavePlanDialogState extends State<SavePlanDialog> {
  final _dateController = TextEditingController(text: '24 June 025');

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(context) => Dialog(
    backgroundColor: Colors.transparent,
    child: Container(
      
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(children: [
            IconButton(
              icon: Icon(Icons.close, color: Colors.black87, size: 24),
              onPressed: () => Get.back(),
            ),
            SizedBox(width: 12),
            Text('Full Body Strength', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black87)),
          ]),
          
          SizedBox(height: 24),
          
          // Divider
          Container(height: 1, color: Colors.grey[300]),
          
          SizedBox(height: 24),
          
          // Date label
          Text('Date', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87)),
          
          SizedBox(height: 12),
          
          // Date input
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: TextField(
              controller: _dateController,
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                suffixIcon: Icon(Icons.calendar_today_outlined, color: Colors.grey[600], size: 20),
              ),
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
          ),
          
          SizedBox(height: 24),
          
          // Checkbox
          Row(children: [
            Container(
              width: 24, height: 24,
              decoration: BoxDecoration(
                color: Color(0xFF4ADE80),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(Icons.check, color: Colors.white, size: 16),
            ),
            SizedBox(width: 12),
            Text('Add This Plan For Everyday', style: TextStyle(fontSize: 16, color: Colors.black87)),
          ]),
          
          SizedBox(height: 32),
          
          // Save button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
          
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFE44D26),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: Text('Save Plan', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    ),
  );
}

// Show dialog function
