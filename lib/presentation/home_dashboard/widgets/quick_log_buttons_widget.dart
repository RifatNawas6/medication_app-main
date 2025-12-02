import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class QuickLogButtonsWidget extends StatelessWidget {
  final Function(String) onQuickLog;

  const QuickLogButtonsWidget({
    super.key,
    required this.onQuickLog,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> quickLogItems = [
      {
        'title': 'Blood Pressure',
        'icon': 'favorite',
        'color': AppTheme.lightTheme.colorScheme.error,
        'key': 'blood_pressure',
      },
      {
        'title': 'Blood Sugar',
        'icon': 'water_drop',
        'color': AppTheme.lightTheme.colorScheme.primary,
        'key': 'blood_sugar',
      },
      {
        'title': 'Temperature',
        'icon': 'thermostat',
        'color': AppTheme.warningLight,
        'key': 'temperature',
      },
      {
        'title': 'Mood',
        'icon': 'sentiment_satisfied',
        'color': AppTheme.lightTheme.colorScheme.tertiary,
        'key': 'mood',
      },
      {
        'title': 'Symptoms',
        'icon': 'healing',
        'color': AppTheme.lightTheme.colorScheme.secondary,
        'key': 'symptoms',
      },
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.w),
            child: Text(
              'Quick Log',
              style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(height: 2.h),
          LayoutBuilder(
            builder: (context, constraints) {
              final double itemWidth = (constraints.maxWidth - (3.w * 4)) / 5;
              return SizedBox(
                height: 16.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 2.w),
                  itemCount: quickLogItems.length,
                  separatorBuilder: (context, index) => SizedBox(width: 3.w),
                  itemBuilder: (context, index) {
                    final item = quickLogItems[index];
                    return GestureDetector(
                      onTap: () => onQuickLog(item['key']),
                      child: Container(
                        width: itemWidth > 100 ? 100 : itemWidth,
                        padding: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                          color: AppTheme.lightTheme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: (item['color'] as Color).withOpacity(0.3),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.shadowLight,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.all(2.w),
                              decoration: BoxDecoration(
                                color: (item['color'] as Color).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: CustomIconWidget(
                                iconName: item['icon'],
                                color: item['color'],
                                size: 28,
                              ),
                            ),
                            SizedBox(height: 1.h),
                            Text(
                              item['title'],
                              style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}