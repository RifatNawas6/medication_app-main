import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class NotificationSettingsSection extends StatelessWidget {
  final Map<String, bool> notificationSettings;
  final Function(String, bool) onToggleNotification;

  const NotificationSettingsSection({
    super.key,
    required this.notificationSettings,
    required this.onToggleNotification,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(4.w),
            child: Text(
              'Notification Settings',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
          ),
          _buildNotificationTile(
            context,
            'Medication Reminders',
            'Get notified when it\'s time to take medication',
            'medication_reminders',
            'medication_liquid',
          ),
          _buildNotificationTile(
            context,
            'Health Tracking Alerts',
            'Reminders to log vitals and symptoms',
            'health_tracking',
            'favorite',
          ),
          _buildNotificationTile(
            context,
            'Care Team Updates',
            'Notifications from healthcare providers',
            'care_team_updates',
            'group',
          ),
          _buildNotificationTile(
            context,
            'Appointment Reminders',
            'Upcoming medical appointments',
            'appointment_reminders',
            'event',
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationTile(
    BuildContext context,
    String title,
    String subtitle,
    String key,
    String iconName,
  ) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.5.h),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        leading: Container(
          padding: EdgeInsets.all(2.w),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: CustomIconWidget(
            iconName: iconName,
            color: Theme.of(context).colorScheme.primary,
            size: 5.w,
          ),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        subtitle: Text(
          subtitle,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        trailing: Switch(
          value: notificationSettings[key] ?? true,
          onChanged: (value) => onToggleNotification(key, value),
        ),
      ),
    );
  }
}
