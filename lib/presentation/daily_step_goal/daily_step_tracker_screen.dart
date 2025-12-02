import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../bloc/pedometer/pedometer_bloc.dart';
import '../../bloc/pedometer/pedometer_state.dart';

class DailyStepTrackerScreen extends StatelessWidget {
  const DailyStepTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Daily Step Tracker'),
        backgroundColor: AppTheme.lightTheme.colorScheme.surface,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: BlocBuilder<PedometerBloc, PedometerState>(
            builder: (context, state) {
              return _buildContentCard(
                context,
                state.stepCount,
                state.stepHistory,
                state.caloriesBurned,
                state.activeMinutes,
                state.distanceKm,
                state.stepGoal,
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildContentCard(
      BuildContext context,
      int currentSteps,
      List<int> stepHistory,
      int caloriesBurned,
      int activeMinutes,
      double distanceKm,
      int stepGoal) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowLight,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Graph title with navigation arrows
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () => _showSnack(
                    context, 'Previous day navigation not implemented yet'),
                icon: CustomIconWidget(
                  iconName: 'chevron_left',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 24,
                ),
              ),
              Text(
                'Today',
                style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              IconButton(
                onPressed: () => _showSnack(
                    context, 'Next day navigation not implemented yet'),
                icon: CustomIconWidget(
                  iconName: 'chevron_right',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 24,
                ),
              ),
            ],
          ),
          SizedBox(height: 1.h),
          Container(
            height: 25.h,
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.lightTheme.colorScheme.outline,
                width: 1,
              ),
            ),
            child: _buildStepHistoryGraph(stepHistory),
          ),
          SizedBox(height: 2.h),

          // Step count title
          Center(
            child: Text(
              'Step Count',
              style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(height: 1.h),

          // Current steps count
          Center(
            child: Text(
              _formatNumber(currentSteps),
              style: AppTheme.lightTheme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.lightTheme.colorScheme.primary,
              ),
            ),
          ),
          SizedBox(height: 1.h),

          // Goal text
          Center(
            child: Text(
              'Goal: ${_formatNumber(stepGoal)} steps',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          SizedBox(height: 2.h),

          // Change Goal button
          Center(
            child: OutlinedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.dailyStepGoal),
              style: OutlinedButton.styleFrom(
                side:
                    BorderSide(color: AppTheme.lightTheme.colorScheme.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.5.h),
              ),
              child: Text(
                'Change Goal',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
            ),
          ),
          SizedBox(height: 4.h),

          // Info cards row
          _buildInfoCardsRow(caloriesBurned, activeMinutes, distanceKm),
        ],
      ),
    );
  }

  Widget _buildStepHistoryGraph(List<int> stepHistory) {
    int maxValue = stepHistory.isNotEmpty
        ? stepHistory.reduce((a, b) => a > b ? a : b)
        : 1;
    if (maxValue == 0) maxValue = 1;

    return LayoutBuilder(
      builder: (context, constraints) {
        final graphWidth = constraints.maxWidth;
        final barWidth =
            (graphWidth / stepHistory.length * 0.8).clamp(4.0, 12.0);

        return Column(
          children: [
            SizedBox(
              height: 150,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: stepHistory.map((value) {
                  double barHeight = 120 * (value / maxValue);
                  barHeight = barHeight < 5 ? 5 : barHeight;
                  return Container(
                    width: barWidth,
                    height: barHeight,
                    decoration: BoxDecoration(
                      color: AppTheme.lightTheme.colorScheme.primary,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(2),
                        topRight: Radius.circular(2),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildInfoCardsRow(
      int caloriesBurned, int activeMinutes, double distanceKm) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildInfoCard(
          icon: 'local_fire_department',
          title: '$caloriesBurned kcal burned',
        ),
        _buildInfoCard(
          icon: 'access_time',
          title: '$activeMinutes min active',
        ),
        _buildInfoCard(
          icon: 'directions_walk',
          title: '${distanceKm.toStringAsFixed(1)} KM walked',
        ),
      ],
    );
  }

  Widget _buildInfoCard({required String icon, required String title}) {
    return Container(
      width: 25.w,
      padding: EdgeInsets.all(2.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowLight,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIconWidget(
            iconName: icon,
            color: AppTheme.lightTheme.colorScheme.primary,
            size: 24,
          ),
          SizedBox(height: 1.h),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
    );
  }

  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]},',
        );
  }
}
