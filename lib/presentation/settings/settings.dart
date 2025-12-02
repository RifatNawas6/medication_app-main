import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import '../../bloc/user_profile/user_profile_bloc.dart';
import '../../bloc/user_profile/user_profile_event.dart';
import '../../bloc/user_profile/user_profile_state.dart';
import './widgets/account_section.dart';
import './widgets/app_preferences_section.dart';
import './widgets/backup_sync_section.dart';
import './widgets/care_team_section.dart';
import './widgets/data_privacy_section.dart';
import './widgets/multi_profile_management_section.dart';
import './widgets/notification_settings_section.dart';
import './widgets/support_section.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  static const String appVersion = "1.2.3";

  // State variables for settings
  Map<String, bool> _notificationSettings = {
    "medication_reminders": true,
    "health_tracking": true,
    "care_team_updates": false,
    "appointment_reminders": true,
  };

  Map<String, dynamic> _userAccount = {
    "email": "sarah.johnson@email.com",
    "provider": "Google",
    "isActive": true,
  };

  List<Map<String, dynamic>> _careTeamMembers = [
    {
      "id": 1,
      "name": "Dr. Michael Chen",
      "role": "Primary Care Physician",
      "avatar":
          "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=150&h=150&fit=crop&crop=face",
      "status": "Active",
      "permissions": ["view_health_data", "medication_management"],
    },
    {
      "id": 2,
      "name": "Jennifer Martinez",
      "role": "Family Caregiver",
      "avatar":
          "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=150&h=150&fit=crop&crop=face",
      "status": "Pending",
      "permissions": ["view_reminders"],
    },
  ];

  Map<String, dynamic> _syncStatus = {
    "connected": true,
    "lastSync": "2 minutes ago",
    "storageUsed": "2.4 MB",
    "storageTotal": "15 GB",
    "storagePercentage": 0.016,
    "autoBackup": true,
  };

  String _selectedTheme = "system";
  String _selectedLanguage = "English";
  Map<String, bool> _accessibilitySettings = {
    "large_text": false,
    "high_contrast": false,
    "voice_announcements": true,
  };

  Map<String, bool> _getNotificationSettings() => _notificationSettings;

  Map<String, dynamic> _getUserAccount() => _userAccount;

  List<Map<String, dynamic>> _getCareTeamMembers() => _careTeamMembers;

  Map<String, dynamic> _getSyncStatus() => _syncStatus;

  String _getSelectedTheme() => _selectedTheme;

  String _getSelectedLanguage() => _selectedLanguage;

  Map<String, bool> _getAccessibilitySettings() => _accessibilitySettings;

  // ==================== Handler Methods ====================
  void _handleNotificationToggle(String key, bool value) async {
    setState(() {
      _notificationSettings[key] = value;
    });
    await _saveNotificationSettings(key, value);
    _showSnackBar(context, "Notification setting updated");
  }

  void _handleSignOut() {
    Navigator.pushNamedAndRemoveUntil(
        context, '/welcome-screen', (route) => false);
  }

  void _handleDeleteAccount() {
    Navigator.pushNamedAndRemoveUntil(
        context, '/welcome-screen', (route) => false);
  }

  void _handleExportData() {
    _showExportDialog(context);
  }

  void _handleDeleteAllData() {
    _showDeleteDataConfirmationDialog(context);
  }

  void _handleViewPrivacyPolicy() {
    _showPrivacyPolicyDialog(context);
  }

  void _handleInviteMember() {
    _showInviteMemberDialog(context);
  }

  void _handleManageMember(Map<String, dynamic> member) {
    _showManageMemberDialog(context, member);
  }

  void _handleThemeChange(String theme) async {
    setState(() {
      _selectedTheme = theme;
    });
    await _saveThemeSetting(theme);
    _showSnackBar(context, "Theme updated to $theme");
  }

  void _handleLanguageChange(String language) async {
    setState(() {
      _selectedLanguage = language;
    });
    await _saveLanguageSetting(language);
    _showSnackBar(context, "Language updated to $language");
  }

  void _handleAccessibilityChange(String key, bool value) async {
    setState(() {
      _accessibilitySettings[key] = value;
    });
    await _saveAccessibilitySetting(key, value);
    _showSnackBar(context, "Accessibility setting updated");
  }

  void _handleManualSync() {
    _showSyncDialog(context);
  }

  void _handleViewStorage() {
    _showStorageDialog(context);
  }

  void _handleHelpDocumentation() {
    _showHelpDocumentationDialog(context);
  }

  void _handleContactSupport() {
    _showContactSupportDialog(context);
  }

  void _handleReportBug() {
    _showReportBugDialog(context);
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showDeleteDataConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Delete All Data',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.error,
                ),
          ),
          content: Text(
            'This will permanently delete all your health data, medication history, and tracking records. This action cannot be undone.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _showSnackBar(context, "Data deletion started");
                // Here you would implement the actual data deletion logic
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
              child: Text('Delete All Data'),
            ),
          ],
        );
      },
    );
  }

  void _showPrivacyPolicyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Privacy Policy',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'We are committed to protecting your privacy and ensuring the security of your health data.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                SizedBox(height: 2.h),
                Text(
                  'Data Collection:',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
                SizedBox(height: 1.h),
                Text(
                  '• Health and medication data you provide\n• Usage analytics to improve the app\n• Device information for security',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                SizedBox(height: 2.h),
                Text(
                  'Data Protection:',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
                SizedBox(height: 1.h),
                Text(
                  '• End-to-end encryption\n• HIPAA compliant storage\n• Regular security audits\n• No data sharing with third parties',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void _showHelpDocumentationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Help Documentation',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHelpItem(
                context,
                'Getting Started',
                'Learn how to set up your profile and add medications',
                'help',
              ),
              _buildHelpItem(
                context,
                'Medication Reminders',
                'Set up and manage your medication notification schedule',
                'notifications',
              ),
              _buildHelpItem(
                context,
                'Health Tracking',
                'Log and monitor your health metrics',
                'monitor_heart',
              ),
              _buildHelpItem(
                context,
                'Care Team',
                'Invite and manage healthcare providers',
                'group',
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHelpItem(
    BuildContext context,
    String title,
    String subtitle,
    String iconName,
  ) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 1.h),
      child: ListTile(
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
              ),
        ),
        subtitle: Text(subtitle),
        trailing: CustomIconWidget(
          iconName: 'chevron_right',
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          size: 5.w,
        ),
        onTap: () {
          Navigator.of(context).pop();
          _showSnackBar(context, "Opening $title documentation");
        },
      ),
    );
  }

  // ==================== Settings Persistence Methods ====================
  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    // Load notification settings
    _notificationSettings = {
      "medication_reminders": prefs.getBool("notification_medication_reminders") ?? true,
      "health_tracking": prefs.getBool("notification_health_tracking") ?? true,
      "care_team_updates": prefs.getBool("notification_care_team_updates") ?? false,
      "appointment_reminders": prefs.getBool("notification_appointment_reminders") ?? true,
    };

    // Load app preferences
    _selectedTheme = prefs.getString("app_theme") ?? "system";
    _selectedLanguage = prefs.getString("app_language") ?? "English";
    _accessibilitySettings = {
      "large_text": prefs.getBool("accessibility_large_text") ?? false,
      "high_contrast": prefs.getBool("accessibility_high_contrast") ?? false,
      "voice_announcements": prefs.getBool("accessibility_voice_announcements") ?? true,
    };
  }

  Future<void> _saveNotificationSettings(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("notification_$key", value);
  }

  Future<void> _saveThemeSetting(String theme) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("app_theme", theme);
  }

  Future<void> _saveLanguageSetting(String language) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("app_language", language);
  }

  Future<void> _saveAccessibilitySetting(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("accessibility_$key", value);
  }

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserProfileBloc, UserProfileState>(
      builder: (context, profileState) {
        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            title: Text(
              'Settings',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            elevation: 0,
            leading: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: CustomIconWidget(
                iconName: 'arrow_back',
                color: Theme.of(context).colorScheme.onSurface,
                size: 6.w,
              ),
            ),
            actions: [
              IconButton(
                onPressed: () => _showSettingsInfo(context),
                icon: CustomIconWidget(
                  iconName: 'info_outline',
                  color: Theme.of(context).colorScheme.onSurface,
                  size: 6.w,
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 2.h),

                // ------------------- Multi-Profile Management Section -------------------
                MultiProfileManagementSection(),

                // ------------------- Profile Section -------------------
                if (profileState.isLoading)
                  const Center(child: CircularProgressIndicator())
                else
                  _buildProfileManagementSection(context, profileState.userProfile),

                // ------------------- Notification Settings -------------------
                NotificationSettingsSection(
                  notificationSettings: _getNotificationSettings(),
                  onToggleNotification: _handleNotificationToggle,
                ),

                // ------------------- Account Section -------------------
                AccountSection(
                  userAccount: _getUserAccount(),
                  onSignOut: _handleSignOut,
                  onDeleteAccount: _handleDeleteAccount,
                ),

                // ------------------- Data & Privacy -------------------
                DataPrivacySection(
                  onExportData: _handleExportData,
                  onDeleteData: _handleDeleteAllData,
                  onPrivacyPolicy: _handleViewPrivacyPolicy,
                ),

                // ------------------- Care Team -------------------
                CareTeamSection(
                  careTeamMembers: _getCareTeamMembers(),
                  onInviteMember: _handleInviteMember,
                  onManageMember: _handleManageMember,
                ),

                // ------------------- App Preferences -------------------
                AppPreferencesSection(
                  selectedTheme: _getSelectedTheme(),
                  selectedLanguage: _getSelectedLanguage(),
                  accessibilitySettings: _getAccessibilitySettings(),
                  onThemeChanged: _handleThemeChange,
                  onLanguageChanged: _handleLanguageChange,
                  onAccessibilityChanged: _handleAccessibilityChange,
                ),

                // ------------------- Backup & Sync -------------------
                BackupSyncSection(
                  syncStatus: _getSyncStatus(),
                  onManualSync: _handleManualSync,
                  onViewStorage: _handleViewStorage,
                ),

                // ------------------- Support -------------------
                SupportSection(
                  appVersion: appVersion,
                  onHelpDocumentation: _handleHelpDocumentation,
                  onContactSupport: _handleContactSupport,
                  onReportBug: _handleReportBug,
                ),

                SizedBox(height: 4.h),
              ],
            ),
          ),
        );
      },
    );
  }

  // ==================== Profile Management Section ====================
  Widget _buildProfileManagementSection(
      BuildContext context, dynamic userProfile) {
    final hasImage = userProfile.imagePath != null &&
        File(userProfile.imagePath!).existsSync();

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Profile Management',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                ),
                // Switch Profile Button
                TextButton(
                  onPressed: () => _showProfileSelectionDialog(context),
                  child: Text(
                    'Switch Profile',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            contentPadding:
                EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
            leading: CircleAvatar(
              radius: 6.w,
              backgroundColor:
                  Theme.of(context).colorScheme.primary.withOpacity(0.1),
              child: hasImage
                  ? ClipOval(
                      child: Image.file(
                        File(userProfile.imagePath!),
                        width: 12.w,
                        height: 12.w,
                        fit: BoxFit.cover,
                      ),
                    )
                  : CustomIconWidget(
                      iconName: 'person',
                      color: Theme.of(context).colorScheme.primary,
                      size: 6.w,
                    ),
            ),
            title: Text(
              userProfile.name,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
            subtitle: Text(
              userProfile.profileType ?? 'Profile',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () => _showCameraOptionsDialog(context, userProfile),
                  icon: CustomIconWidget(
                    iconName: 'camera_alt',
                    color: Theme.of(context).colorScheme.primary,
                    size: 5.w,
                  ),
                ),
                IconButton(
                  onPressed: () => _showEditProfileDialog(context, userProfile),
                  icon: CustomIconWidget(
                    iconName: 'edit',
                    color: Theme.of(context).colorScheme.primary,
                    size: 5.w,
                  ),
                ),
              ],
            ),
            onTap: () => _showEditProfileDialog(context, userProfile),
          ),
        ],
      ),
    );
  }

  // ==================== Profile Selection and Camera Dialogs ====================
  void _showProfileSelectionDialog(BuildContext context) {
    final userProfiles = context.read<UserProfileBloc>().state.userProfiles;

    if (userProfiles.length <= 1) {
      _showSnackBar(context, "No other profiles available to switch to");
      return;
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Switch Profile',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          content: Container(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: userProfiles.length,
              itemBuilder: (context, index) {
                final profile = userProfiles[index];
                final hasImage = profile.imagePath != null &&
                    File(profile.imagePath!).existsSync();

                return ListTile(
                  leading: CircleAvatar(
                    radius: 5.w,
                    backgroundColor:
                        Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                    child: hasImage
                        ? ClipOval(
                            child: Image.file(
                              File(profile.imagePath!),
                              width: 10.w,
                              height: 10.w,
                              fit: BoxFit.cover,
                            ),
                          )
                        : CustomIconWidget(
                            iconName: 'person',
                            color: Theme.of(context).colorScheme.primary,
                            size: 5.w,
                          ),
                  ),
                  title: Text(
                    profile.name,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  subtitle: Text(
                    profile.profileType ?? 'Profile',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                  selected: profile.name == context.read<UserProfileBloc>().state.userProfile.name,
                  selectedTileColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                  onTap: () {
                    context.read<UserProfileBloc>().add(SwitchToProfileEvent(index));
                    Navigator.pop(context);
                    _showSnackBar(context, "Switched to ${profile.name}");
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
          ],
        );
      },
    );
  }

  void _showCameraOptionsDialog(BuildContext context, dynamic userProfile) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'Add Profile Photo',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            SizedBox(height: 2.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCameraOption(
                  context,
                  'Camera',
                  'camera_alt',
                  () {
                    Navigator.pop(context);
                    _pickImageFromCamera(context, userProfile);
                  },
                ),
                _buildCameraOption(
                  context,
                  'Gallery',
                  'photo_library',
                  () {
                    Navigator.pop(context);
                    _pickImageFromGallery(context, userProfile);
                  },
                ),
              ],
            ),
            SizedBox(height: 2.h),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  Widget _buildCameraOption(
    BuildContext context,
    String title,
    String iconName,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 35.w,
        padding: EdgeInsets.symmetric(vertical: 3.h),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
          ),
        ),
        child: Column(
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: Theme.of(context).colorScheme.primary,
              size: 6.w,
            ),
            SizedBox(height: 1.h),
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImageFromCamera(BuildContext context, dynamic userProfile) async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      _updateProfileImage(context, image.path, userProfile);
    }
  }

  Future<void> _pickImageFromGallery(BuildContext context, dynamic userProfile) async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      _updateProfileImage(context, image.path, userProfile);
    }
  }

  void _updateProfileImage(BuildContext context, String imagePath, dynamic userProfile) {
    // Update the current active profile with the new image path
    final bloc = context.read<UserProfileBloc>();
    final state = bloc.state;

    // Find the index of the current active profile in the list
    int profileIndex = state.userProfiles.indexWhere((profile) =>
        profile.name == state.userProfile.name);

    if (profileIndex != -1) {
      // Update the specific profile in the list
      final updatedProfile = state.userProfiles[profileIndex].copyWith(
        imagePath: imagePath
      );
      bloc.add(UpdateUserProfileEvent(profileIndex, updatedProfile));

      // If this is the current active profile, also update it separately
      if (profileIndex == state.userProfiles.indexOf(state.userProfile)) {
        bloc.add(UpdateProfileImageFromPathEvent(imagePath));
      }
    } else {
      // If we couldn't find the current profile in the list, update via path
      bloc.add(UpdateProfileImageFromPathEvent(imagePath));
    }

    _showSnackBar(context, "Profile photo updated successfully");
  }

  // ==================== Dialogs ====================
  void _showSettingsInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Settings Information'),
        content: const Text(
            'Manage your MTT Care Giver Assistant preferences, profiles, and account settings.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  void _showEditProfileDialog(BuildContext context, dynamic userProfile) {
    final TextEditingController nameController =
        TextEditingController(text: userProfile.name);
    final TextEditingController relationshipController =
        TextEditingController(text: userProfile.relationship ?? '');
    final TextEditingController ageController =
        TextEditingController(text: userProfile.age ?? '');
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) {
        return Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 12.w,
                      height: 0.5.h,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.outline,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text('Edit Profile',
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.w600)),
                    SizedBox(height: 2.h),
                    // Name field
                    TextFormField(
                      controller: nameController,
                      decoration: InputDecoration(
                        labelText: 'Name',
                        prefixIcon: CustomIconWidget(
                          iconName: 'person',
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                          size: 24,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                              ? 'Please enter your name'
                              : null,
                    ),
                    SizedBox(height: 2.h),
                    // Relationship field
                    TextFormField(
                      controller: relationshipController,
                      decoration: InputDecoration(
                        labelText: 'Relationship',
                        prefixIcon: CustomIconWidget(
                          iconName: 'family_restroom',
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                          size: 24,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    SizedBox(height: 2.h),
                    // Age field
                    TextFormField(
                      controller: ageController,
                      decoration: InputDecoration(
                        labelText: 'Age',
                        prefixIcon: CustomIconWidget(
                          iconName: 'cake',
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                          size: 24,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 2.h),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                // Update the profile in BLoC
                                final updatedProfile = userProfile.copyWith(
                                  name: nameController.text.trim(),
                                  relationship: relationshipController.text.trim(),
                                  age: ageController.text.trim(),
                                );

                                final bloc = context.read<UserProfileBloc>();
                                final state = bloc.state;
                                int profileIndex = state.userProfiles.indexWhere((profile) =>
                                    profile.name == state.userProfile.name);

                                if (profileIndex != -1) {
                                  bloc.add(UpdateUserProfileEvent(profileIndex, updatedProfile));
                                }

                                Navigator.pop(context);
                                _showSnackBar(context, "Profile updated successfully");
                              }
                            },
                            child: const Text('Save'),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 2.h),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // ==================== Other Dialogs ====================
  void _showExportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Export Health Data'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Choose the format for your health data export:'),
            SizedBox(height: 2.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.table_chart),
                  label: const Text('CSV'),
                ),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.picture_as_pdf),
                  label: const Text('PDF'),
                ),
              ],
            )
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _showInviteMemberDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final controller = TextEditingController();
        return AlertDialog(
          title: Text(
            'Invite Care Team Member',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: controller,
                decoration: InputDecoration(
                  labelText: 'Email Address',
                  hintText: 'Enter email to invite',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 2.h),
              Text(
                'Choose permissions for this team member:',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              CheckboxListTile(
                title: Text('View Health Data'),
                value: true,
                onChanged: (bool? value) {},
              ),
              CheckboxListTile(
                title: Text('Manage Medications'),
                value: false,
                onChanged: (bool? value) {},
              ),
              CheckboxListTile(
                title: Text('Receive Alerts'),
                value: true,
                onChanged: (bool? value) {},
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.isNotEmpty && controller.text.contains('@')) {
                  Navigator.of(context).pop();
                  _showSnackBar(context, "Invitation sent to ${controller.text}");
                } else {
                  _showSnackBar(context, "Please enter a valid email address");
                }
              },
              child: Text('Send Invitation'),
            ),
          ],
        );
      },
    );
  }

  void _showManageMemberDialog(BuildContext context, dynamic member) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Manage Team Member',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: CircleAvatar(
                  child: Text(member['name'][0]),
                ),
                title: Text(member['name']),
                subtitle: Text(member['role']),
              ),
              SizedBox(height: 2.h),
              Text(
                'Adjust permissions:',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              CheckboxListTile(
                title: Text('View Health Data'),
                value: member['permissions'].contains('view_health_data'),
                onChanged: (bool? value) {},
              ),
              CheckboxListTile(
                title: Text('Manage Medications'),
                value: member['permissions'].contains('medication_management'),
                onChanged: (bool? value) {},
              ),
              CheckboxListTile(
                title: Text('Receive Alerts'),
                value: member['permissions'].contains('receive_alerts'),
                onChanged: (bool? value) {},
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Close'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _showSnackBar(context, "Permissions updated");
              },
              child: Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _showSyncDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Manual Sync',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 2.h),
              Text(
                'Syncing your data with cloud storage...',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              SizedBox(height: 1.h),
              Text(
                'This may take a few moments.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        );
      },
    );

    // Simulate sync process
    Future.delayed(Duration(seconds: 3)).then((_) {
      if (context.mounted) {
        Navigator.of(context).pop(); // Close progress dialog
        setState(() {
          _syncStatus['lastSync'] = "Just now";
        });
        _showSnackBar(context, "Data synced successfully");
      }
    });
  }

  void _showStorageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Storage Details',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Data breakdown:',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
                SizedBox(height: 1.h),
                _buildStorageDetailItem('Medication Data', '1.2 MB'),
                _buildStorageDetailItem('Health Records', '0.8 MB'),
                _buildStorageDetailItem('Media Files', '0.4 MB'),
                SizedBox(height: 2.h),
                Text(
                  'Storage limits:',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
                SizedBox(height: 1.h),
                LinearProgressIndicator(
                  value: 0.016, // 2.4 MB of 15 GB
                  backgroundColor:
                      Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    0.016 > 0.80
                        ? Theme.of(context).colorScheme.error
                        : Theme.of(context).colorScheme.primary,
                  ),
                ),
                SizedBox(height: 0.5.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '2.4 MB used',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text(
                      '15 GB total',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildStorageDetailItem(String title, String size) {
    return Container(
      margin: EdgeInsets.only(bottom: 1.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Text(
            size,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }

  void _showContactSupportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final emailController = TextEditingController();
        final messageController = TextEditingController();

        return AlertDialog(
          title: Text(
            'Contact Support',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Please provide your contact information and describe the issue:',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              SizedBox(height: 2.h),
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Email Address',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 1.h),
              TextFormField(
                controller: messageController,
                decoration: InputDecoration(
                  labelText: 'Describe your issue',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                maxLines: 4,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (emailController.text.isNotEmpty &&
                    emailController.text.contains('@') &&
                    messageController.text.isNotEmpty) {
                  Navigator.of(context).pop();
                  _showSnackBar(context, "Support request submitted. We'll contact you soon.");
                } else {
                  _showSnackBar(context, "Please fill in all required fields");
                }
              },
              child: Text('Send Request'),
            ),
          ],
        );
      },
    );
  }

  void _showReportBugDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final titleController = TextEditingController();
        final descriptionController = TextEditingController();

        return AlertDialog(
          title: Text(
            'Report a Bug',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Help us improve the app by reporting issues:',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              SizedBox(height: 2.h),
              TextFormField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: 'Issue Title',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 1.h),
              TextFormField(
                controller: descriptionController,
                decoration: InputDecoration(
                  labelText: 'Describe the bug',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                maxLines: 4,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isNotEmpty &&
                    descriptionController.text.isNotEmpty) {
                  Navigator.of(context).pop();
                  _showSnackBar(context, "Bug report submitted. Thank you for helping us improve!");
                } else {
                  _showSnackBar(context, "Please fill in all required fields");
                }
              },
              child: Text('Submit Report'),
            ),
          ],
        );
      },
    );
  }
}
