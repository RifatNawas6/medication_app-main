// import 'package:flutter/material.dart';
// import 'package:sizer/sizer.dart';
// import 'package:provider/provider.dart';

// import '../../core/app_export.dart';
// import '../../theme/app_theme.dart';
// import '../../providers/user_profile_provider.dart';
// import '../profile_setup/widgets/profile_form.dart';

// class EditProfileScreen extends StatefulWidget {
//   const EditProfileScreen({Key? key}) : super(key: key);

//   @override
//   State<EditProfileScreen> createState() => _EditProfileScreenState();
// }

// class _EditProfileScreenState extends State<EditProfileScreen> {
//   Map<String, dynamic> _profileFormData = {};
//   bool _isFormValid = false;
//   String? _profileType;

//   @override
//   void initState() {
//     super.initState();
//     // Initialize with current user profile data
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final profileProvider = Provider.of<UserProfileProvider>(context, listen: false);
//       final userProfile = profileProvider.userProfile;
      
//       // Set default profile type or detect from existing profile
//       _profileType = 'Caregiver'; // Default to Caregiver
      
//       setState(() {
//         _profileFormData = {
//           'name': userProfile.name,
//           'isValid': true,
//         };
//         _isFormValid = true;
//       });
//     });
//   }

//   void _saveProfile() async {
//     if (!_isFormValid) return;
    
//     try {
//       final profileProvider = Provider.of<UserProfileProvider>(context, listen: false);
      
//       if (_profileFormData['name'] != null && _profileFormData['name'].isNotEmpty) {
//         // Update the user's name
//         await profileProvider.updateUserName(_profileFormData['name']);
        
//         // Also update the profile in the profiles list
//         // Find the index of the current profile in the profiles list
//         final currentProfileIndex = profileProvider.userProfiles.indexWhere(
//           (profile) => profile.name == profileProvider.userProfile.name
//         );
        
//         if (currentProfileIndex != -1) {
//           // Create updated profile with new name
//           final updatedProfile = profileProvider.userProfile.copyWith(
//             name: _profileFormData['name'],
//           );
          
//           // Update the profile in the list
//           await profileProvider.updateUserProfile(currentProfileIndex, updatedProfile);
//         }
//       }
      
//       // Show success message
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               'Profile updated successfully!',
//               style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
//                 color: AppTheme.lightTheme.colorScheme.onPrimary,
//               ),
//             ),
//             backgroundColor: AppTheme.lightTheme.colorScheme.tertiary,
//             behavior: SnackBarBehavior.floating,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(12),
//             ),
//             duration: const Duration(seconds: 2),
//           ),
//         );

//         // Navigate back after a brief delay
//         Future.delayed(const Duration(seconds: 1), () {
//           if (mounted) {
//             Navigator.pop(context);
//           }
//         });
//       }
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Failed to update profile: $e'),
//             backgroundColor: Colors.red,
//             behavior: SnackBarBehavior.floating,
//           ),
//         );
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
//       appBar: AppBar(
//         backgroundColor: AppTheme.lightTheme.colorScheme.surface,
//         title: Text(
//           'Edit Profile',
//           style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
//             fontWeight: FontWeight.w600,
//             color: AppTheme.lightTheme.colorScheme.onSurface,
//           ),
//         ),
//         leading: IconButton(
//           icon: CustomIconWidget(
//             iconName: 'arrow_back',
//             color: AppTheme.lightTheme.colorScheme.onSurface,
//             size: 24,
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         elevation: 0,
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(4.w),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(height: 2.h),
//             Text(
//               'Profile Information',
//               style: AppTheme.lightTheme.textTheme.headlineMedium?.copyWith(
//                 fontWeight: FontWeight.w700,
//                 color: AppTheme.lightTheme.colorScheme.onSurface,
//               ),
//             ),
//             SizedBox(height: 1.h),
//             Text(
//               'Update your profile information.',
//               style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
//                 color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
//                 height: 1.5,
//               ),
//             ),
//             SizedBox(height: 4.h),
//             ProfileForm(
//               profileType: _profileType ?? 'Caregiver',
//               initialData: _profileFormData,
//               onFormChanged: (formData) {
//                 setState(() {
//                   _profileFormData = formData;
//                   _isFormValid = formData['isValid'] ?? false;
//                 });
//               },
//             ),
//             SizedBox(height: 4.h),
//           ],
//         ),
//       ),
//       bottomNavigationBar: Container(
//         padding: EdgeInsets.all(4.w),
//         decoration: BoxDecoration(
//           color: AppTheme.lightTheme.colorScheme.surface,
//           boxShadow: [
//             BoxShadow(
//               color: AppTheme.lightTheme.colorScheme.shadow,
//               blurRadius: 8,
//               offset: const Offset(0, -2),
//             ),
//           ],
//         ),
//         child: SafeArea(
//           child: Row(
//             children: [
//               Expanded(
//                 child: OutlinedButton(
//                   onPressed: () => Navigator.pop(context),
//                   child: Text('Cancel'),
//                 ),
//               ),
//               SizedBox(width: 4.w),
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: _isFormValid ? _saveProfile : null,
//                   child: Text('Save Changes'),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }