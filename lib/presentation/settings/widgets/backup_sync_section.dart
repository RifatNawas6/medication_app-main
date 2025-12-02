import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class BackupSyncSection extends StatelessWidget {
  final Map<String, dynamic> syncStatus;
  final VoidCallback onManualSync;
  final VoidCallback onViewStorage;

  const BackupSyncSection({
    super.key,
    required this.syncStatus,
    required this.onManualSync,
    required this.onViewStorage,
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
              'Backup & Sync',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
          ),
          _buildSyncStatusTile(context),
          _buildManualSyncTile(context),
          _buildStorageTile(context),
          _buildAutoBackupTile(context),
        ],
      ),
    );
  }

  Widget _buildSyncStatusTile(BuildContext context) {
    final bool isConnected = syncStatus['connected'] as bool;
    final String lastSync = syncStatus['lastSync'] as String;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.5.h),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        leading: Container(
          padding: EdgeInsets.all(2.w),
          decoration: BoxDecoration(
            color: (isConnected
                    ? Theme.of(context).colorScheme.tertiary
                    : Theme.of(context).colorScheme.error)
                .withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: CustomIconWidget(
            iconName: isConnected ? 'cloud_done' : 'cloud_off',
            color: isConnected
                ? Theme.of(context).colorScheme.tertiary
                : Theme.of(context).colorScheme.error,
            size: 5.w,
          ),
        ),
        title: Text(
          'Cloud Sync Status',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isConnected ? 'Connected to Firebase' : 'Offline - No Connection',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isConnected
                        ? Theme.of(context).colorScheme.tertiary
                        : Theme.of(context).colorScheme.error,
                  ),
            ),
            if (isConnected) ...[
              SizedBox(height: 0.5.h),
              Text(
                'Last sync: $lastSync',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ],
        ),
        trailing: Container(
          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
          decoration: BoxDecoration(
            color: (isConnected
                    ? Theme.of(context).colorScheme.tertiary
                    : Theme.of(context).colorScheme.error)
                .withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            isConnected ? 'Online' : 'Offline',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: isConnected
                      ? Theme.of(context).colorScheme.tertiary
                      : Theme.of(context).colorScheme.error,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
      ),
    );
  }

  Widget _buildManualSyncTile(BuildContext context) {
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
            iconName: 'sync',
            color: Theme.of(context).colorScheme.primary,
            size: 5.w,
          ),
        ),
        title: Text(
          'Manual Sync',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        subtitle: Text(
          'Sync your data with cloud storage now',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        trailing: CustomIconWidget(
          iconName: 'chevron_right',
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          size: 5.w,
        ),
        onTap: onManualSync,
      ),
    );
  }

  Widget _buildStorageTile(BuildContext context) {
    final String storageUsed = syncStatus['storageUsed'] as String;
    final String storageTotal = syncStatus['storageTotal'] as String;
    final double storagePercentage = syncStatus['storagePercentage'] as double;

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
            iconName: 'storage',
            color: Theme.of(context).colorScheme.primary,
            size: 5.w,
          ),
        ),
        title: Text(
          'Storage Usage',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$storageUsed of $storageTotal used',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            SizedBox(height: 1.h),
            LinearProgressIndicator(
              value: storagePercentage / 100,
              backgroundColor:
                  Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
              valueColor: AlwaysStoppedAnimation<Color>(
                storagePercentage > 80
                    ? Theme.of(context).colorScheme.error
                    : Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
        trailing: CustomIconWidget(
          iconName: 'chevron_right',
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          size: 5.w,
        ),
        onTap: onViewStorage,
      ),
    );
  }

  Widget _buildAutoBackupTile(BuildContext context) {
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
            iconName: 'backup',
            color: Theme.of(context).colorScheme.primary,
            size: 5.w,
          ),
        ),
        title: Text(
          'Auto Backup',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        subtitle: Text(
          'Automatically backup data daily',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        trailing: Switch(
          value: syncStatus['autoBackup'] as bool,
          onChanged: (value) {
            // Handle auto backup toggle
          },
        ),
      ),
    );
  }
}
