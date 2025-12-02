import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../bloc/pedometer/pedometer_bloc.dart';
import '../../bloc/pedometer/pedometer_event.dart';
import '../../bloc/pedometer/pedometer_state.dart';

class DailyStepGoalScreen extends StatefulWidget {
  const DailyStepGoalScreen({Key? key}) : super(key: key);

  @override
  State<DailyStepGoalScreen> createState() => _DailyStepGoalScreenState();
}

class _DailyStepGoalScreenState extends State<DailyStepGoalScreen> {
  late int _selectedStepGoal;
  late PageController _pageController;

  static const int minStepGoal = 1000;
  static const int maxStepGoal = 100000;
  static const int stepIncrement = 1000;

  @override
  void initState() {
    super.initState();
    final currentGoal = context.read<PedometerBloc>().state.stepGoal;
    _selectedStepGoal = currentGoal.clamp(minStepGoal, maxStepGoal);

    final initialPage = (_selectedStepGoal - minStepGoal) ~/ stepIncrement;
    _pageController =
        PageController(initialPage: initialPage, viewportFraction: 0.3);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Set Goal',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Color(0xFF212529),
          ),
        ),
        backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 8.h),
            // Step goal picker
            Expanded(
              child: Stack(
                children: [
                  // Highlight background for selected value
                  Center(
                    child: Container(
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppTheme.lightTheme.colorScheme.primary
                            .withAlpha(25),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  PageView.builder(
                    controller: _pageController,
                    scrollDirection: Axis.vertical,
                    itemCount:
                        ((maxStepGoal - minStepGoal) ~/ stepIncrement) + 1,
                    onPageChanged: (index) {
                      setState(() {
                        _selectedStepGoal =
                            minStepGoal + (index * stepIncrement);
                      });
                    },
                    itemBuilder: (context, index) {
                      final stepValue = minStepGoal + (index * stepIncrement);
                      final isSelected = stepValue == _selectedStepGoal;
                      return Center(
                        child: Text(
                          _formatNumber(stepValue),
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: isSelected ? 64 : 64 * 0.9,
                            fontWeight: FontWeight.bold,
                            color: isSelected
                                ? AppTheme.lightTheme.colorScheme.primary
                                : AppTheme
                                    .lightTheme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 4.h),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: const Color(0xFFE9ECEF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 1.5.h),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF212529),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 4.w),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _saveStepGoal,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppTheme.primaryLight,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 1.5.h),
                    ),
                    child: Text(
                      'Save Goal',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.onPrimaryLight,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.h),
          ],
        ),
      ),
    );
  }

  void _saveStepGoal() {
    context.read<PedometerBloc>().add(SaveStepGoal(_selectedStepGoal));
    Navigator.pop(context);
  }

  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]},',
        );
  }
}
