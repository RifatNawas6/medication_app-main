import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

import '../../../bloc/medication/medication_bloc.dart';
import '../../../bloc/medication/medication_event.dart';
import '../../../core/app_export.dart';

class TodaysMedicationsWidget extends StatelessWidget {
  final List<Map<String, dynamic>> medications;
  final Function(Map<String, dynamic>, bool) onMedicationStatusChanged;

  const TodaysMedicationsWidget({
    super.key,
    required this.medications,
    required this.onMedicationStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Today\'s Medications',
                  style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${medications.where((med) => med['taken'] == true).length}/${medications.length} taken',
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Container(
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
            child: medications.isEmpty
                ? Container(
                    padding: EdgeInsets.all(6.w),
                    child: Column(
                      children: [
                        CustomIconWidget(
                          iconName: 'medication',
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                          size: 48,
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          'No medications for today',
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: AppTheme
                                .lightTheme.colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: medications.length,
                    separatorBuilder: (context, index) => Divider(
                      color: AppTheme.lightTheme.colorScheme.outline
                          .withValues(alpha: 0.2),
                      height: 1,
                    ),
                    itemBuilder: (context, index) {
                      final medication = medications[index];
                      final bool isTaken = medication['taken'] ?? false;
                      final bool isOverdue = medication['isOverdue'] ?? false;

                      return Dismissible(
                        key: Key('medication_${medication['id']}'),
                        background: Container(
                          color: AppTheme.lightTheme.colorScheme.tertiary,
                          alignment: Alignment.centerLeft,
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Row(
                            children: [
                              CustomIconWidget(
                                iconName: 'check',
                                color:
                                    AppTheme.lightTheme.colorScheme.onTertiary,
                                size: 24,
                              ),
                              SizedBox(width: 2.w),
                              Text(
                                'Mark as Taken',
                                style: AppTheme.lightTheme.textTheme.bodyMedium
                                    ?.copyWith(
                                  color: AppTheme
                                      .lightTheme.colorScheme.onTertiary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        secondaryBackground: Container(
                          color: AppTheme.lightTheme.colorScheme.error,
                          alignment: Alignment.centerRight,
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                'Mark as Skipped',
                                style: AppTheme.lightTheme.textTheme.bodyMedium
                                    ?.copyWith(
                                  color:
                                      AppTheme.lightTheme.colorScheme.onError,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(width: 2.w),
                              CustomIconWidget(
                                iconName: 'close',
                                color: AppTheme.lightTheme.colorScheme.onError,
                                size: 24,
                              ),
                            ],
                          ),
                        ),
                        onDismissed: (direction) {
                          if (direction == DismissDirection.endToStart) {
                            context
                                .read<MedicationBloc>()
                                .add(DeleteMedication(medication['id']));
                          }
                        },
                        child: ListTile(
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 4.w, vertical: 1.h),
                          leading: Checkbox(
                            value: isTaken,
                            onChanged: (value) {
                              onMedicationStatusChanged(
                                  medication, value ?? false);
                            },
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          title: Text(
                            medication['name'] ?? 'Unknown Medication',
                            style: AppTheme.lightTheme.textTheme.bodyMedium
                                ?.copyWith(
                              fontWeight: FontWeight.w500,
                              decoration:
                                  isTaken ? TextDecoration.lineThrough : null,
                              color: isTaken
                                  ? AppTheme
                                      .lightTheme.colorScheme.onSurfaceVariant
                                  : AppTheme.lightTheme.colorScheme.onSurface,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${medication['dosage']} ${medication['medicineType']} • ${medication['time'] ?? 'Any time'}',
                                style: AppTheme.lightTheme.textTheme.bodySmall
                                    ?.copyWith(
                                  color: AppTheme
                                      .lightTheme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              if (isOverdue && !isTaken) ...[
                                SizedBox(height: 0.5.h),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 2.w, vertical: 0.5.h),
                                  decoration: BoxDecoration(
                                    color: AppTheme.lightTheme.colorScheme.error
                                        .withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    'OVERDUE',
                                    style: AppTheme
                                        .lightTheme.textTheme.labelSmall
                                        ?.copyWith(
                                      color:
                                          AppTheme.lightTheme.colorScheme.error,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          trailing: isTaken
                              ? CustomIconWidget(
                                  iconName: 'check_circle',
                                  color:
                                      AppTheme.lightTheme.colorScheme.tertiary,
                                  size: 24,
                                )
                              : isOverdue
                                  ? CustomIconWidget(
                                      iconName: 'warning',
                                      color:
                                          AppTheme.lightTheme.colorScheme.error,
                                      size: 24,
                                    )
                                  : CustomIconWidget(
                                      iconName: 'alarm',
                                      color: AppTheme.lightTheme.colorScheme
                                          .onSurfaceVariant,
                                      size: 24,
                                    ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
