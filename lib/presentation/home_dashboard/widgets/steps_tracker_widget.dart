import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';
import '../../../bloc/pedometer/pedometer_bloc.dart';
import '../../../bloc/pedometer/pedometer_state.dart';
import '../../../core/app_export.dart';

class StepsTrackerWidget extends StatelessWidget {
  final VoidCallback onTap;

  const StepsTrackerWidget({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PedometerBloc, PedometerState>(
      builder: (context, state) {
        final int currentSteps = state.stepCount;
        final int targetSteps = state.stepGoal;

        final double progress = targetSteps > 0
            ? (currentSteps / targetSteps).clamp(0.0, 1.0)
            : 0.0;
        final double progressPercentage = progress * 100;

        return GestureDetector(
          onTap: onTap,
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.shadowLight,
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 60,
                      height: 60,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 6,
                        backgroundColor: AppTheme.lightTheme.colorScheme.outline
                            .withAlpha(50),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          progress >= 1.0
                              ? AppTheme.lightTheme.colorScheme.tertiary
                              : AppTheme.lightTheme.colorScheme.primary,
                        ),
                      ),
                    ),
                    CustomIconWidget(
                      iconName: 'directions_walk',
                      color: progress >= 1.0
                          ? AppTheme.lightTheme.colorScheme.tertiary
                          : AppTheme.lightTheme.colorScheme.primary,
                      size: 24,
                    ),
                  ],
                ),
                SizedBox(width: 4.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Daily Steps',
                            style: AppTheme.lightTheme.textTheme.titleMedium
                                ?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              if (ModalRoute.of(context) != null) {
                                Navigator.pushNamed(
                                    context, AppRoutes.dailyStepTracker);
                              }
                            },
                            child: CustomIconWidget(
                              iconName: 'chevron_right',
                              color: AppTheme
                                  .lightTheme.colorScheme.onSurfaceVariant,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 0.5.h),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: currentSteps.toString().replaceAllMapped(
                                    RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                                    (m) => '${m[1]},',
                                  ),
                              style: AppTheme.lightTheme.textTheme.headlineSmall
                                  ?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: progress >= 1.0
                                    ? AppTheme.lightTheme.colorScheme.tertiary
                                    : AppTheme.lightTheme.colorScheme.primary,
                              ),
                            ),
                            TextSpan(
                              text:
                                  ' / ${targetSteps.toString().replaceAllMapped(
                                        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                                        (m) => '${m[1]},',
                                      )}',
                              style: AppTheme.lightTheme.textTheme.bodyMedium
                                  ?.copyWith(
                                color: AppTheme
                                    .lightTheme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 1.h),
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 2.w, vertical: 0.5.h),
                            decoration: BoxDecoration(
                              color: progress >= 1.0
                                  ? AppTheme.lightTheme.colorScheme.tertiary
                                      .withAlpha(30)
                                  : AppTheme.lightTheme.colorScheme.primary
                                      .withAlpha(30),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${progressPercentage.toInt()}% Complete',
                              style: AppTheme.lightTheme.textTheme.labelSmall
                                  ?.copyWith(
                                color: progress >= 1.0
                                    ? AppTheme.lightTheme.colorScheme.tertiary
                                    : AppTheme.lightTheme.colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          if (progress >= 1.0) ...[
                            SizedBox(width: 2.w),
                            CustomIconWidget(
                              iconName: 'emoji_events',
                              color: AppTheme.lightTheme.colorScheme.tertiary,
                              size: 16,
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
