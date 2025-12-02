import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ProfileManagementSection extends StatelessWidget {
  final List<Map<String, dynamic>> profiles;
  final Function(Map<String, dynamic>) onEditProfile;
  final VoidCallback onAddProfile;

  const ProfileManagementSection({
    super.key,
    required this.profiles,
    required this.onEditProfile,
    required this.onAddProfile,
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
              'Profile Management',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
          ),
          ...profiles.map((profile) => _buildProfileTile(context, profile)),
          _buildAddProfileTile(context),
        ],
      ),
    );
  }

  Widget _buildProfileTile(BuildContext context, Map<String, dynamic> profile) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        leading: CircleAvatar(
          radius: 6.w,
          backgroundColor:
              Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
          child: profile['avatar'] != null
              ? CustomImageWidget(
                  imageUrl: profile['avatar'] as String,
                  width: 12.w,
                  height: 12.w,
                  fit: BoxFit.cover,
                )
              : CustomIconWidget(
                  iconName: 'person',
                  color: Theme.of(context).colorScheme.primary,
                  size: 6.w,
                ),
        ),
        title: Text(
          profile['name'] as String,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        subtitle: Text(
          profile['relationship'] as String,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        trailing: IconButton(
          onPressed: () => onEditProfile(profile),
          icon: CustomIconWidget(
            iconName: 'edit',
            color: Theme.of(context).colorScheme.primary,
            size: 5.w,
          ),
        ),
        onTap: () => onEditProfile(profile),
      ),
    );
  }

  Widget _buildAddProfileTile(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        leading: CircleAvatar(
          radius: 6.w,
          backgroundColor:
              Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
          child: CustomIconWidget(
            iconName: 'add',
            color: Theme.of(context).colorScheme.primary,
            size: 6.w,
          ),
        ),
        title: Text(
          'Add Profile',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
        subtitle: Text(
          'Add family member or caregiver',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        onTap: onAddProfile,
      ),
    );
  }
}
