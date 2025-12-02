import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:mtt_care_giver_assistant/bloc/medication/medication_bloc.dart';
import 'package:mtt_care_giver_assistant/bloc/medication/medication_event.dart';
import 'package:mtt_care_giver_assistant/core/app_export.dart';
import 'package:mtt_care_giver_assistant/services/local/notification_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AlarmNotificationScreen extends StatefulWidget {
  final String? payload;

  const AlarmNotificationScreen({Key? key, this.payload}) : super(key: key);

  @override
  State<AlarmNotificationScreen> createState() => _AlarmNotificationScreenState();
}

class _AlarmNotificationScreenState extends State<AlarmNotificationScreen> {
  Map<String, dynamic>? medicationData;
  bool _isAlarmStopped = false;

  @override
  void initState() {
    super.initState();
    _parsePayload();
  }

  void _parsePayload() {
    if (widget.payload != null) {
      try {
        medicationData = jsonDecode(widget.payload!);
      } catch (e) {
        debugPrint('Error parsing notification payload: $e');
      }
    }
  }

  void _stopAlarm() {
    setState(() {
      _isAlarmStopped = true;
    });
    
    // Cancel the notification
    if (medicationData != null && medicationData!['id'] != null) {
      final notificationService = NotificationService.getInstance();
      notificationService.cancelNotification(medicationData!['id']);
    }
    
    // Navigate back after a short delay
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        Navigator.of(context).pop();
      }
    });
  }

  void _markAsTaken() {
    if (medicationData != null) {
      // Update medication status in BLoC
      context.read<MedicationBloc>().add(
        UpdateMedicationStatus(
          medicationData!['id'],
          taken: true,
          timeSlot: medicationData!['slot'],
        ),
      );
    }
    
    _stopAlarm();
  }

  Future<void> _snooze(int minutes) async {
    if (medicationData != null) {
      final notificationService = NotificationService.getInstance();
      final now = DateTime.now();
      final snoozeTime = now.add(Duration(minutes: minutes));
      
      // Schedule a new notification for the snooze time
      final medication = {
        'id': medicationData!['id'],
        'name': medicationData!['name'],
        'dosage': medicationData!['dosage'] ?? '1',
        'medicineType': medicationData!['medicineType'] ?? 'Medicine',
        'timeSlots': [medicationData!['slot']],
        'customTimes': {medicationData!['slot']: '${snoozeTime.hour.toString().padLeft(2, '0')}:${snoozeTime.minute.toString().padLeft(2, '0')}'},
        'startDate': now.toIso8601String(),
        'endDate': now.add(Duration(days: 365)).toIso8601String(),
      };

      final scheduledTime = tz.TZDateTime.from(snoozeTime, tz.local);
      
      await notificationService.scheduleMedicationNotification(
        medication,
        id: medicationData!['id'],
        title: "Snoozed Medication Reminder",
        body: "Time to take ${medication['name']} (Snoozed)",
        scheduledTime: scheduledTime,
        playSound: true,
        enableVibration: true,
      );

      _stopAlarm();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.colorScheme.surface,
      body: SafeArea(
        child: Stack(
          children: [
            // Main content
            Container(
              padding: EdgeInsets.all(4.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Alarm icon
                  Container(
                    width: 15.w,
                    height: 15.w,
                    decoration: BoxDecoration(
                      color: AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(75),
                    ),
                    child: CustomIconWidget(
                      iconName: 'alarm',
                      color: AppTheme.lightTheme.colorScheme.primary,
                      size: 8.w,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  
                  // Medication information
                  Container(
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                      color: AppTheme.lightTheme.colorScheme.background,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Time for Medication!',
                          style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.lightTheme.colorScheme.onSurface,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 2.h),
                        Container(
                          padding: EdgeInsets.all(2.w),
                          decoration: BoxDecoration(
                            color: AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            medicationData?['name'] ?? 'Unknown Medication',
                            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.lightTheme.colorScheme.primary,
                            ),
                          ),
                        ),
                        if (medicationData?['slot'] != null) ...[
                          SizedBox(height: 1.h),
                          Text(
                            'Slot: ${medicationData!['slot']}',
                            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  SizedBox(height: 4.h),
                  
                  // Action buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Snooze button
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _showSnoozeOptions(),
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 2.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            side: BorderSide(
                              color: AppTheme.lightTheme.colorScheme.secondary,
                              width: 2,
                            ),
                          ),
                          child: Column(
                            children: [
                              CustomIconWidget(
                                iconName: 'snooze',
                                color: AppTheme.lightTheme.colorScheme.secondary,
                                size: 6.w,
                              ),
                              SizedBox(height: 1.h),
                              Text(
                                'Snooze',
                                style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                                  color: AppTheme.lightTheme.colorScheme.secondary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 2.w),
                      
                      // Stop Alarm button
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _stopAlarm(),
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 2.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            side: BorderSide(
                              color: AppTheme.lightTheme.colorScheme.error,
                              width: 2,
                            ),
                          ),
                          child: Column(
                            children: [
                              CustomIconWidget(
                                iconName: 'stop',
                                color: AppTheme.lightTheme.colorScheme.error,
                                size: 6.w,
                              ),
                              SizedBox(height: 1.h),
                              Text(
                                'Stop Alarm',
                                style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                                  color: AppTheme.lightTheme.colorScheme.error,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  
                  // I Took It button
                  ElevatedButton(
                    onPressed: () => _markAsTaken(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.lightTheme.colorScheme.tertiary,
                      foregroundColor: AppTheme.lightTheme.colorScheme.onTertiary,
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      minimumSize: Size(double.infinity, 0),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomIconWidget(
                          iconName: 'check',
                          color: AppTheme.lightTheme.colorScheme.onTertiary,
                          size: 5.w,
                        ),
                        SizedBox(width: 2.w),
                        Text(
                          'I Took It',
                          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.lightTheme.colorScheme.onTertiary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            // Close button (top right)
            Positioned(
              top: 2.w,
              right: 2.w,
              child: IconButton(
                onPressed: () => _stopAlarm(),
                icon: CustomIconWidget(
                  iconName: 'close',
                  color: AppTheme.lightTheme.colorScheme.onSurface,
                  size: 6.w,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSnoozeOptions() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12.w,
              height: 1.h,
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'Snooze Options',
              style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 2.h),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _snoozeOptions.length,
              separatorBuilder: (context, index) => SizedBox(height: 1.h),
              itemBuilder: (context, index) {
                final option = _snoozeOptions[index];
                return ListTile(
                  leading: Container(
                    padding: EdgeInsets.all(1.w),
                    decoration: BoxDecoration(
                      color: AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: CustomIconWidget(
                      iconName: 'timer',
                      color: AppTheme.lightTheme.colorScheme.primary,
                      size: 5.w,
                    ),
                  ),
                  title: Text(
                    option['label'] as String,
                    style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  subtitle: Text(
                    'Wait ${option['minutes']} minutes',
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 4.w,
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _snooze(option['minutes'] as int);
                  },
                );
              },
            ),
            SizedBox(height: 2.h),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 1.5.h),
                side: BorderSide(
                  color: AppTheme.lightTheme.colorScheme.error,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Cancel',
                style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.error,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  final List<Map<String, dynamic>> _snoozeOptions = [
    {'label': '5 minutes', 'minutes': 5},
    {'label': '10 minutes', 'minutes': 10},
    {'label': '15 minutes', 'minutes': 15},
    {'label': '30 minutes', 'minutes': 30},
  ];
}