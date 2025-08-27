import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ProgressPhysicalAdd extends StatefulWidget {
  const ProgressPhysicalAdd({super.key});

  @override
  State<ProgressPhysicalAdd> createState() => _ProgressPhysicalAddState();
}

class _ProgressPhysicalAddState extends State<ProgressPhysicalAdd> {
  DateTime selectedDate = DateTime.now();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController fatController = TextEditingController();

  void _selectDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  void dispose() {
    weightController.dispose();
    fatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white, // Set dialog background color to white
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: 343,
        height: 458,
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Color(0xFFE0E0E0)),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.close),
                  ),
                  Text(
                    DateFormat('d MMMM y').format(selectedDate),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      // Add logic to submit data
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      textStyle: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.white, // Add white text color here
                      ),
                    ),
                    child: const Text(
                      'Add Data',
                      style: TextStyle(color: Colors.white), // Ensure text is white
                    ),
                  ),
                ],
              ),
            ),

            // Body
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Date Field
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Date', style: TextStyle(color: Colors.grey[700])),
                  ),
                  const SizedBox(height: 4),
                  GestureDetector(
                    onTap: _selectDate,
                    child: Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            DateFormat('d MMMM y').format(selectedDate),
                            style: const TextStyle(fontSize: 16),
                          ),
                          const Icon(Icons.calendar_today_outlined, size: 20),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Weight Field
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Weight', style: TextStyle(color: Colors.grey[700])),
                  ),
                  const SizedBox(height: 4),
                  TextField(
                    controller: weightController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: '85 kg',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Fat % Field
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Fat %', style: TextStyle(color: Colors.grey[700])),
                  ),

                  TextField(
                    controller: fatController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: '15.5 %',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // VO2 MAX
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'VO2 MAX',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ),
                  const SizedBox(height: 4),
                  TextField(
                    controller: fatController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: '45.5',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}