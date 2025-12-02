// import 'package:flutter/material.dart';
// import 'package:sizer/sizer.dart';
// import 'package:provider/provider.dart';

// import '../../../core/app_export.dart';
// import '../../../providers/pedometer_provider.dart';

// class StepGoalDialog extends StatefulWidget {
//   const StepGoalDialog({Key? key}) : super(key: key);

//   @override
//   State<StepGoalDialog> createState() => _StepGoalDialogState();
// }

// class _StepGoalDialogState extends State<StepGoalDialog> {
//   late int _stepGoal;
//   late TextEditingController _stepGoalController;

//   @override
//   void initState() {
//     super.initState();
//     _stepGoal = Provider.of<PedometerProvider>(context, listen: false).stepGoal;
//     _stepGoalController = TextEditingController(text: _stepGoal.toString());
//   }

//   @override
//   void dispose() {
//     _stepGoalController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(4.w),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 12.w,
//             height: 0.5.h,
//             decoration: BoxDecoration(
//               color: AppTheme.lightTheme.colorScheme.outline,
//               borderRadius: BorderRadius.circular(2),
//             ),
//           ),
//           SizedBox(height: 2.h),
//           Text(
//             'Set Daily Step Goal',
//             style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           SizedBox(height: 2.h),
//           TextFormField(
//             controller: _stepGoalController,
//             decoration: InputDecoration(
//               labelText: 'Step Goal',
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               prefixIcon: CustomIconWidget(
//                 iconName: 'directions_walk',
//                 color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
//                 size: 20,
//               ),
//             ),
//             keyboardType: TextInputType.number,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Please enter a step goal';
//               }
//               final stepGoal = int.tryParse(value);
//               if (stepGoal == null || stepGoal <= 0) {
//                 return 'Please enter a valid number';
//               }
//               if (stepGoal > 100000) {
//                 return 'Step goal cannot exceed 100,000';
//               }
//               return null;
//             },
//           ),
//           SizedBox(height: 2.h),
//           Row(
//             children: [
//               Expanded(
//                 child: OutlinedButton(
//                   onPressed: () => Navigator.pop(context),
//                   child: const Text('Cancel'),
//                 ),
//               ),
//               SizedBox(width: 4.w),
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: _saveStepGoal,
//                   child: const Text('Save'),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 2.h),
//         ],
//       ),
//     );
//   }

//   void _saveStepGoal() async {
//     final stepGoal = int.tryParse(_stepGoalController.text);
//     if (stepGoal != null && stepGoal > 0 && stepGoal <= 100000) {
//       final pedometerProvider = Provider.of<PedometerProvider>(context, listen: false);
//       await pedometerProvider.saveStepGoal(stepGoal);
//       if (context.mounted) {
//         Navigator.pop(context);
//       }
//     }
//   }
// }
