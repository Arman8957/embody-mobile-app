// // ...existing code...
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:michaelcurranmc/features/progress/services/progress_services.dart';
// // ...existing code...

// class ProgressPhysicalAdd extends StatefulWidget {
//   const ProgressPhysicalAdd({super.key});

//   @override
//   State<ProgressPhysicalAdd> createState() => _ProgressPhysicalAddState();
// }

// class _ProgressPhysicalAddState extends State<ProgressPhysicalAdd> {
//   DateTime selectedDate = DateTime.now();
//   final TextEditingController weightController = TextEditingController();
//   final TextEditingController heightController = TextEditingController(); // added
//   final TextEditingController fatController = TextEditingController();
//   final TextEditingController vo2Controller = TextEditingController(); // added
//   final ProgressService _progressService = ProgressService(); // added
//   bool _isSubmitting = false; // added

//   void _selectDate() async {
//     DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: selectedDate,
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2100),
//     );
//     if (picked != null) {
//       setState(() {
//         selectedDate = picked;
//       });
//     }
//   }

//   @override
//   void dispose() {
//     weightController.dispose();
//     heightController.dispose(); // added
//     fatController.dispose();
//     vo2Controller.dispose(); // added
//     super.dispose();
//   }

//   Future<void> _submit() async {
//     final weight = double.tryParse(weightController.text);
//     final height = double.tryParse(heightController.text);
//     final fat = double.tryParse(fatController.text);
//     final vo2 = double.tryParse(vo2Controller.text);

//     if (weight == null || height == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please enter valid weight and height')),
//       );
//       return;
//     }

//     setState(() => _isSubmitting = true);
//     final recordedAt = DateTime(
//       selectedDate.year,
//       selectedDate.month,
//       selectedDate.day,
//       DateTime.now().hour,
//       DateTime.now().minute,
//     );

//     final created = await _progressService.createBmi(
//       weightKg: weight,
//       heightCm: height,
//       fatPercentage: fat,
//       vo2Max: vo2,
//       recordedAt: recordedAt,
//     );

//     setState(() => _isSubmitting = false);

//     if (!mounted) return;

//     if (created != null) {
//       Navigator.pop(context);
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('BMI posted successfully')),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Failed to post BMI')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: Colors.white, // Set dialog background color to white
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       insetPadding: const EdgeInsets.symmetric(horizontal: 16),
//       child: SizedBox(
//         width: 343,
//         height: 600,
//         child: Column(
//           children: [
//             // Header
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//               decoration: const BoxDecoration(
//                 border: Border(
//                   bottom: BorderSide(color: Color(0xFFE0E0E0)),
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   InkWell(
//                     onTap: () => Navigator.pop(context),
//                     child: const Icon(Icons.close),
//                   ),
//                   Text(
//                     DateFormat('d MMMM y').format(selectedDate),
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   ElevatedButton(
//                     onPressed: _isSubmitting ? null : _submit,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.black,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(6),
//                       ),
//                       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                       textStyle: const TextStyle(
//                         fontWeight: FontWeight.w600,
//                         color: Colors.white,
//                       ),
//                     ),
//                     child: _isSubmitting
//                         ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
//                         : const Text(
//                             'Add Data',
//                             style: TextStyle(color: Colors.white),
//                           ),
//                   ),
//                 ],
//               ),
//             ),

//             // Body
//             Padding(
//               padding: const EdgeInsets.all(16),
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     // Date Field
//                     Align(
//                       alignment: Alignment.centerLeft,
//                       child: Text('Date', style: TextStyle(color: Colors.grey[700])),
//                     ),
//                     const SizedBox(height: 4),
//                     GestureDetector(
//                       onTap: _selectDate,
//                       child: Container(
//                         height: 48,
//                         padding: const EdgeInsets.symmetric(horizontal: 12),
//                         decoration: BoxDecoration(
//                           border: Border.all(color: Colors.grey.shade300),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               DateFormat('d MMMM y').format(selectedDate),
//                               style: const TextStyle(fontSize: 16),
//                             ),
//                             const Icon(Icons.calendar_today_outlined, size: 20),
//                           ],
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 16),

//                     // Weight Field
//                     Align(
//                       alignment: Alignment.centerLeft,
//                       child: Text('Weight (kg)', style: TextStyle(color: Colors.grey[700])),
//                     ),
//                     const SizedBox(height: 4),
//                     TextField(
//                       controller: weightController,
//                       keyboardType: TextInputType.numberWithOptions(decimal: true),
//                       decoration: InputDecoration(
//                         hintText: 'weight in kg',
//                         border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//                         contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//                       ),
//                     ),
//                     const SizedBox(height: 16),

//                     // Height Field
//                     Align(
//                       alignment: Alignment.centerLeft,
//                       child: Text('Height (cm)', style: TextStyle(color: Colors.grey[700])),
//                     ),
//                     const SizedBox(height: 4),
//                     TextField(
//                       controller: heightController,
//                       keyboardType: TextInputType.numberWithOptions(decimal: true),
//                       decoration: InputDecoration(
//                         hintText: '175',
//                         border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//                         contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//                       ),
//                     ),
//                     const SizedBox(height: 16),

//                     // Fat % Field
//                     Align(
//                       alignment: Alignment.centerLeft,
//                       child: Text('Fat %', style: TextStyle(color: Colors.grey[700])),
//                     ),
//                     const SizedBox(height: 4),
//                     TextField(
//                       controller: fatController,
//                       keyboardType: TextInputType.numberWithOptions(decimal: true),
//                       decoration: InputDecoration(
//                         hintText: '15.5',
//                         border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//                         contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//                       ),
//                     ),
//                     const SizedBox(height: 16),

//                     // VO2 MAX
//                     Align(
//                       alignment: Alignment.centerLeft,
//                       child: Text(
//                         'VO2 MAX',
//                         style: TextStyle(color: Colors.grey[700]),
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     TextField(
//                       controller: vo2Controller,
//                       keyboardType: TextInputType.numberWithOptions(decimal: true),
//                       decoration: InputDecoration(
//                         hintText: '45.5',
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         contentPadding: const EdgeInsets.symmetric(
//                           horizontal: 12,
//                           vertical: 12,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// // ...existing code...



// ...existing imports...
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:michaelcurranmc/features/progress/services/progress_services.dart';
// ...existing imports...

class ProgressPhysicalAdd extends StatefulWidget {
  const ProgressPhysicalAdd({super.key});

  @override
  State<ProgressPhysicalAdd> createState() => _ProgressPhysicalAddState();
}

class _ProgressPhysicalAddState extends State<ProgressPhysicalAdd> {
  DateTime selectedDate = DateTime.now();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController fatController = TextEditingController();
  final TextEditingController vo2Controller = TextEditingController();
  final ProgressService _progressService = ProgressService();
  bool _isSubmitting = false;

  void _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  @override
  void dispose() {
    weightController.dispose();
    heightController.dispose();
    fatController.dispose();
    vo2Controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final weight = double.tryParse(weightController.text);
    final height = double.tryParse(heightController.text);
    final fat = double.tryParse(fatController.text);
    final vo2 = double.tryParse(vo2Controller.text);

    if (weight == null || height == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter valid weight and height')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    // Build a LOCAL date-time from the selected DATE + current TIME
    final localRecordedAt = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      DateTime.now().hour,
      DateTime.now().minute,
    );

    final created = await _progressService.createBmi(
      weightKg: weight,
      heightCm: height,
      fatPercentage: fat,
      vo2Max: vo2,
      recordedAt: localRecordedAt, // Service converts to UTC before sending
    );

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (created != null) {
      // Optional: refresh caches/UI here (e.g., fetch history)
      // final history = await _progressService.getBmiHistory();
      // setState(() { /* update state with history */ });

      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('BMI posted successfully')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to post BMI')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: 343,
        height: 600,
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
                    onPressed: _isSubmitting ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      textStyle: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    child: _isSubmitting
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                          )
                        : const Text('Add Data', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),

            // Body
            Padding(
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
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
                      child: Text('Weight (kg)', style: TextStyle(color: Colors.grey[700])),
                    ),
                    const SizedBox(height: 4),
                    TextField(
                      controller: weightController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        hintText: 'weight in kg',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Height Field
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Height (cm)', style: TextStyle(color: Colors.grey[700])),
                    ),
                    const SizedBox(height: 4),
                    TextField(
                      controller: heightController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        hintText: '175',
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
                    const SizedBox(height: 4),
                    TextField(
                      controller: fatController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        hintText: '15.5',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // VO2 MAX
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('VO2 MAX', style: TextStyle(color: Colors.grey[700])),
                    ),
                    const SizedBox(height: 4),
                    TextField(
                      controller: vo2Controller,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        hintText: '45.5',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// ...existing code...
