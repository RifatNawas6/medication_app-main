import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class AppPreferencesSection extends StatelessWidget {
  final String selectedTheme;
  final String selectedLanguage;
  final Map<String, bool> accessibilitySettings;
  final Function(String) onThemeChanged;
  final Function(String) onLanguageChanged;
  final Function(String, bool) onAccessibilityChanged;

  const AppPreferencesSection({
    super.key,
    required this.selectedTheme,
    required this.selectedLanguage,
    required this.accessibilitySettings,
    required this.onThemeChanged,
    required this.onLanguageChanged,
    required this.onAccessibilityChanged,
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
              'App Preferences',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
          ),
          _buildThemeTile(context),
          _buildLanguageTile(context),
          _buildAccessibilityTile(
            context,
            'Large Text',
            'Increase text size for better readability',
            'large_text',
            'text_fields',
          ),
          _buildAccessibilityTile(
            context,
            'High Contrast',
            'Improve visibility with high contrast colors',
            'high_contrast',
            'contrast',
          ),
          _buildAccessibilityTile(
            context,
            'Voice Announcements',
            'Hear medication reminders and alerts',
            'voice_announcements',
            'record_voice_over',
          ),
        ],
      ),
    );
  }

  Widget _buildThemeTile(BuildContext context) {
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
            iconName: 'palette',
            color: Theme.of(context).colorScheme.primary,
            size: 5.w,
          ),
        ),
        title: Text(
          'Theme',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        subtitle: Text(
          _getThemeDisplayName(selectedTheme),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        trailing: CustomIconWidget(
          iconName: 'chevron_right',
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          size: 5.w,
        ),
        onTap: () => _showThemeDialog(context),
      ),
    );
  }

  Widget _buildLanguageTile(BuildContext context) {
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
            iconName: 'language',
            color: Theme.of(context).colorScheme.primary,
            size: 5.w,
          ),
        ),
        title: Text(
          'Language',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        subtitle: Text(
          selectedLanguage,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        trailing: CustomIconWidget(
          iconName: 'chevron_right',
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          size: 5.w,
        ),
        onTap: () => _showLanguageDialog(context),
      ),
    );
  }

  Widget _buildAccessibilityTile(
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
          value: accessibilitySettings[key] ?? false,
          onChanged: (value) => onAccessibilityChanged(key, value),
        ),
      ),
    );
  }

  String _getThemeDisplayName(String theme) {
    switch (theme) {
      case 'light':
        return 'Light Mode';
      case 'dark':
        return 'Dark Mode';
      case 'system':
        return 'System Default';
      default:
        return 'System Default';
    }
  }

  void _showThemeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Choose Theme',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildThemeOption(context, 'Light Mode', 'light'),
              _buildThemeOption(context, 'Dark Mode', 'dark'),
              _buildThemeOption(context, 'System Default', 'system'),
            ],
          ),
        );
      },
    );
  }

  Widget _buildThemeOption(BuildContext context, String title, String value) {
    return RadioListTile<String>(
      title: Text(title),
      value: value,
      groupValue: selectedTheme,
      onChanged: (String? newValue) {
        if (newValue != null) {
          onThemeChanged(newValue);
          Navigator.of(context).pop();
        }
      },
    );
  }

  void _showLanguageDialog(BuildContext context) {
    final languages = ['English', 'Spanish', 'French', 'German', 'Italian'];

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Choose Language',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: languages
                .map(
                  (language) => RadioListTile<String>(
                    title: Text(language),
                    value: language,
                    groupValue: selectedLanguage,
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        onLanguageChanged(newValue);
                        Navigator.of(context).pop();
                      }
                    },
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}
