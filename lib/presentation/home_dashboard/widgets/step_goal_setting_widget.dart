// import 'package:flutter/material.dart';
// import 'package:sizer/sizer.dart';
// import 'package:provider/provider.dart';

// import '../../../core/app_export.dart';
// import '../../../providers/pedometer_provider.dart';

// class StepGoalSettingWidget extends StatefulWidget {
//   final VoidCallback onTap;

//   const StepGoalSettingWidget({Key? key, required this.onTap}) : super(key: key);

//   @override
//   State<StepGoalSettingWidget> createState() => _StepGoalSettingWidgetState();
// }

// class _StepGoalSettingWidgetState extends State<StepGoalSettingWidget> {
//   late int _stepGoal;

//   @override
//   void initState() {
//     super.initState();
//     _stepGoal = Provider.of<PedometerProvider>(context, listen: false).stepGoal;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final pedometerProvider = Provider.of<PedometerProvider>(context);
    
//     return GestureDetector(
//       onTap: widget.onTap,
//       child: Container(
//         margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
//         padding: EdgeInsets.all(4.w),
//         decoration: BoxDecoration(
//           color: AppTheme.lightTheme.colorScheme.surface,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: AppTheme.shadowLight,
//               blurRadius: 8,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: EdgeInsets.all(3.w),
//               decoration: BoxDecoration(
//                 color: AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: CustomIconWidget(
//                 iconName: 'flag',
//                 color: AppTheme.lightTheme.colorScheme.primary,
//                 size: 24,
//               ),
//             ),
//             SizedBox(width: 4.w),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Daily Step Goal',
//                     style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   SizedBox(height: 0.5.h),
//                   Text(
//                     '${pedometerProvider.stepGoal.toString().replaceAllMapped(
//                           RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
//                           (Match m) => '${m[1]},',
//                         )} steps',
//                     style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
//                       color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             CustomIconWidget(
//               iconName: 'chevron_right',
//               color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
//               size: 20,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }