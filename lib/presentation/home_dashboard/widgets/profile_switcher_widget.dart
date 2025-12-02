// import 'package:flutter/material.dart';
// import 'package:sizer/sizer.dart';
// import 'package:provider/provider.dart';
// import 'dart:io';

// import '../../../core/app_export.dart';
// import '../../../providers/user_profile_provider.dart';
// import '../../../models/user_profile.dart';
// import '../../../routes/app_routes.dart';

// class ProfileSwitcherWidget extends StatelessWidget {
//   final Function() onProfileSettingsTap;

//   const ProfileSwitcherWidget({
//     super.key,
//     required this.onProfileSettingsTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final userProfileProvider = Provider.of<UserProfileProvider>(context);
//     final userProfile = userProfileProvider.userProfile;

//     return GestureDetector(
//       onTap: () => _showProfileOptions(context, userProfileProvider),
//       child: Container(
//         padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
//         decoration: BoxDecoration(
//           color: AppTheme.lightTheme.colorScheme.surface,
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(
//             color: AppTheme.lightTheme.colorScheme.outline.withOpacity(0.5),
//           ),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             CircleAvatar(
//               radius: 18,
//               backgroundColor: AppTheme.lightTheme.colorScheme.primary.withOpacity(0.1),
//               child: _buildProfileImage(userProfile),
//             ),
//             SizedBox(width: 2.w),
//             Flexible(
//               child: Text(
//                 userProfile.name,
//                 style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
//                   fontWeight: FontWeight.w600,
//                 ),
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//             SizedBox(width: 1.w),
//             CustomIconWidget(
//               iconName: 'keyboard_arrow_down',
//               color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
//               size: 20,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _showProfileOptions(BuildContext context, UserProfileProvider userProfileProvider) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (BuildContext context) {
//         return Container(
//           padding: EdgeInsets.all(4.w),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'Select Profile',
//                     style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   IconButton(
//                     icon: CustomIconWidget(
//                       iconName: 'close',
//                       color: AppTheme.lightTheme.colorScheme.onSurface,
//                       size: 24,
//                     ),
//                     onPressed: () => Navigator.pop(context),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 2.h),
              
//               // Profile list
//               ConstrainedBox(
//                 constraints: BoxConstraints(
//                   maxHeight: 40.h,
//                 ),
//                 child: ListView.builder(
//                   shrinkWrap: true,
//                   itemCount: userProfileProvider.userProfiles.length + 1, // +1 for add new
//                   itemBuilder: (context, index) {
//                     // All profiles
//                     if (index < userProfileProvider.userProfiles.length) {
//                       final profile = userProfileProvider.userProfiles[index];
                      
//                       // Check if this is the current profile
//                       final isCurrent = profile.name == userProfileProvider.userProfile.name && 
//                                         profile.imagePath == userProfileProvider.userProfile.imagePath;
                      
//                       return _buildProfileOption(
//                         context,
//                         profile,
//                         isSelected: isCurrent,
//                         onTap: () {
//                           if (!isCurrent) {
//                             userProfileProvider.switchToProfile(index);
//                           }
//                           Navigator.pop(context);
//                         },
//                       );
//                     }
                    
//                     // Add new profile option
//                     if (index == userProfileProvider.userProfiles.length) {
//                       return Column(
//                         children: [
//                           SizedBox(height: 1.h),
//                           Divider(
//                             color: AppTheme.lightTheme.colorScheme.outline.withOpacity(0.5),
//                             thickness: 1,
//                           ),
//                           SizedBox(height: 1.h),
//                           ListTile(
//                             contentPadding: EdgeInsets.zero,
//                             leading: Container(
//                               width: 40,
//                               height: 40,
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 border: Border.all(
//                                   color: AppTheme.lightTheme.colorScheme.primary,
//                                   width: 2,
//                                 ),
//                               ),
//                               child: Center(
//                                 child: CustomIconWidget(
//                                   iconName: 'add',
//                                   color: AppTheme.lightTheme.colorScheme.primary,
//                                   size: 20,
//                                 ),
//                               ),
//                             ),
//                             title: Text(
//                               'Add New Profile',
//                               style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                             onTap: () {
//                               Navigator.pop(context);
//                               Navigator.pushNamed(context, AppRoutes.profileSetup);
//                             },
//                           ),
//                         ],
//                       );
//                     }
                    
//                     return const SizedBox.shrink();
//                   },
//                 ),
//               ),
              
//               SizedBox(height: 2.h),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildProfileOption(
//     BuildContext context,
//     UserProfile profile,
//     {required bool isSelected, required Function() onTap}) {
//     return ListTile(
//       contentPadding: EdgeInsets.zero,
//       leading: CircleAvatar(
//         radius: 20,
//         backgroundColor: AppTheme.lightTheme.colorScheme.primary.withOpacity(0.1),
//         child: _buildProfileImage(profile),
//       ),
//       title: Text(
//         profile.name,
//         style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
//           fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
//           color: isSelected 
//               ? AppTheme.lightTheme.colorScheme.primary 
//               : AppTheme.lightTheme.colorScheme.onSurface,
//         ),
//       ),
//       trailing: isSelected
//           ? CustomIconWidget(
//               iconName: 'check',
//               color: AppTheme.lightTheme.colorScheme.primary,
//               size: 20,
//             )
//           : null,
//       onTap: onTap,
//     );
//   }

//   Widget _buildProfileImage(UserProfile userProfile) {
//     if (userProfile.imagePath != null) {
//       // Check if it's an avatar
//       if (userProfile.imagePath!.startsWith('avatar:')) {
//         final avatarName = userProfile.imagePath!.substring(7); // Remove 'avatar:' prefix
//         IconData iconData = Icons.person;
        
//         // Map avatar names to icons
//         switch (avatarName) {
//           case 'Woman 1':
//             iconData = Icons.female;
//             break;
//           case 'Woman 2':
//             iconData = Icons.woman;
//             break;
//           case 'Man 1':
//             iconData = Icons.male;
//             break;
//           case 'Man 2':
//             iconData = Icons.man;
//             break;
//         }
        
//         return Icon(
//           iconData,
//           color: AppTheme.lightTheme.colorScheme.primary,
//           size: 20,
//         );
//       } else {
//         // It's a file path
//         try {
//           return ClipOval(
//             child: Image.file(
//               File(userProfile.imagePath!),
//               width: 36,
//               height: 36,
//               fit: BoxFit.cover,
//             ),
//           );
//         } catch (e) {
//           // If image loading fails, fall back to default icon
//           return CustomIconWidget(
//             iconName: 'person',
//             color: AppTheme.lightTheme.colorScheme.primary,
//             size: 20,
//           );
//         }
//       }
//     } else {
//       // No image, show default person icon
//       return CustomIconWidget(
//         iconName: 'person',
//         color: AppTheme.lightTheme.colorScheme.primary,
//         size: 20,
//       );
//     }
//   }
// }