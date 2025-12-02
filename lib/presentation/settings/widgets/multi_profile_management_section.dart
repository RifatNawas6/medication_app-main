import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';
import 'package:image_picker/image_picker.dart';

import '../../../bloc/user_profile/user_profile_bloc.dart';
import '../../../bloc/user_profile/user_profile_event.dart';
import '../../../bloc/user_profile/user_profile_state.dart';
import '../../../core/app_export.dart';
import '../../../models/user_profile.dart';

class MultiProfileManagementSection extends StatelessWidget {
  const MultiProfileManagementSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserProfileBloc, UserProfileState>(
      builder: (context, state) {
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'User Profiles',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                    ),
                    TextButton(
                      onPressed: () => _showAddProfileDialog(context),
                      child: Text(
                        'Add Profile',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
              // Current Active Profile
              _buildCurrentProfileTile(context, state.userProfile),
              // Other Profiles
              if (state.userProfiles.length > 1) ...[
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Text(
                    'Other Profiles',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ),
                ...state.userProfiles
                    .where((profile) => profile.name != state.userProfile.name)
                    .map(
                      (profile) => _buildProfileTile(
                        context,
                        profile,
                        isCurrent: false,
                        onTap: () => _switchToProfile(
                            context, state.userProfiles.indexOf(profile)),
                        onEdit: () => _showEditProfileDialog(context, profile),
                        onDelete: () => _showDeleteProfileDialog(context,
                            state.userProfiles.indexOf(profile), profile.name),
                      ),
                    ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildCurrentProfileTile(BuildContext context, UserProfile profile) {
    final hasImage =
        profile.imagePath != null && _imageFileExists(profile.imagePath!);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.5.h),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        leading: Container(
          width: 12.w,
          height: 12.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
          ),
          child: ClipOval(
            child: hasImage
                ? Image.file(
                    File(profile.imagePath!),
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
        ),
        title: Text(
          profile.name,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        subtitle: Text(
          profile.relationship ?? 'User Profile',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        trailing: Container(
          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
          decoration: BoxDecoration(
            color:
                Theme.of(context).colorScheme.tertiary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'Active',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.tertiary,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
        onTap: () => _showEditProfileDialog(context, profile),
      ),
    );
  }

  Widget _buildProfileTile(
    BuildContext context,
    UserProfile profile, {
    required bool isCurrent,
    required VoidCallback onTap,
    required VoidCallback onEdit,
    required VoidCallback onDelete,
  }) {
    final hasImage =
        profile.imagePath != null && _imageFileExists(profile.imagePath!);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.5.h),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        leading: Container(
          width: 12.w,
          height: 12.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
          ),
          child: ClipOval(
            child: hasImage
                ? Image.file(
                    File(profile.imagePath!),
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
        ),
        title: Text(
          profile.name,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        subtitle: Text(
          profile.relationship ?? 'User Profile',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'switch') {
              onTap();
            } else if (value == 'edit') {
              onEdit();
            } else if (value == 'delete') {
              onDelete();
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'switch',
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'account_circle',
                    color: Theme.of(context).colorScheme.onSurface,
                    size: 4.w,
                  ),
                  SizedBox(width: 2.w),
                  Text('Switch to Profile'),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'edit',
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'edit',
                    color: Theme.of(context).colorScheme.onSurface,
                    size: 4.w,
                  ),
                  SizedBox(width: 2.w),
                  Text('Edit Profile'),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'delete',
                    color: Theme.of(context).colorScheme.error,
                    size: 4.w,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    'Delete Profile',
                    style:
                        TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                ],
              ),
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }

  static bool _imageFileExists(String? imagePath) {
    if (imagePath == null) return false;
    try {
      return File(imagePath).existsSync();
    } catch (e) {
      return false;
    }
  }

  static void _switchToProfile(BuildContext context, int index) {
    context.read<UserProfileBloc>().add(SwitchToProfileEvent(index));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Switched to profile'),
        backgroundColor: Theme.of(context).colorScheme.tertiary,
      ),
    );
  }

  static void _showAddProfileDialog(BuildContext context) {
    final nameController = TextEditingController();
    String? selectedProfileType = 'myself';
    String? selectedImagePath;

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
        child: StatefulBuilder(
          builder: (context, setState) {
            return SingleChildScrollView(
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
                    'Add New Profile',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  SizedBox(height: 2.h),
                  // Profile Image
                  Center(
                    child: GestureDetector(
                      onTap: () => _showImagePickerOptionsForNewProfile(
                          context, setState, (imagePath) {
                        setState(() {
                          selectedImagePath = imagePath;
                        });
                      }),
                      child: Container(
                        width: 20.w,
                        height: 20.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context)
                              .colorScheme
                              .primary
                              .withValues(alpha: 0.1),
                          border: Border.all(
                            color: Theme.of(context)
                                .colorScheme
                                .primary
                                .withValues(alpha: 0.3),
                            width: 2,
                          ),
                        ),
                        child: selectedImagePath != null
                            ? ClipOval(
                                child: Image.file(
                                  File(selectedImagePath!),
                                  width: 20.w,
                                  height: 20.w,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomIconWidget(
                                    iconName: 'camera_alt',
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    size: 24,
                                  ),
                                  SizedBox(height: 0.5.h),
                                  Text(
                                    'Add Photo',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),
                  SizedBox(height: 2.h),
                  TextFormField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: 'Profile Name',
                      prefixIcon: CustomIconWidget(
                        iconName: 'person',
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        size: 24,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    'Profile Type',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  SizedBox(height: 1.h),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(
                        value: 'myself',
                        label: Text('Myself'),
                      ),
                      ButtonSegment(
                        value: 'someone_else',
                        label: Text('Someone Else'),
                      ),
                    ],
                    selected: {selectedProfileType ?? 'myself'},
                    onSelectionChanged: (newSelection) {
                      setState(() {
                        selectedProfileType = newSelection.first;
                      });
                    },
                  ),
                  SizedBox(height: 3.h),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text('Cancel'),
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            if (nameController.text.trim().isNotEmpty) {
                              final newProfile = UserProfile(
                                name: nameController.text.trim(),
                                profileType: selectedProfileType,
                                imagePath:
                                    selectedImagePath, // Include the selected image path
                              );
                              context
                                  .read<UserProfileBloc>()
                                  .add(AddUserProfileEvent(newProfile));
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Profile added successfully'),
                                  backgroundColor:
                                      Theme.of(context).colorScheme.tertiary,
                                ),
                              );
                            }
                          },
                          child: Text('Add Profile'),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  static void _showEditProfileDialog(
      BuildContext context, UserProfile profile) {
    final nameController = TextEditingController(text: profile.name);
    final relationshipController =
        TextEditingController(text: profile.relationship ?? '');
    final ageController = TextEditingController(text: profile.age ?? '');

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
        child: StatefulBuilder(
          builder: (context, setState) {
            return SingleChildScrollView(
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
                    'Edit Profile',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  SizedBox(height: 2.h),
                  // Profile Image
                  Center(
                    child: GestureDetector(
                      onTap: () => _showImagePickerOptions(context, profile),
                      child: Container(
                        width: 20.w,
                        height: 20.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context)
                              .colorScheme
                              .primary
                              .withValues(alpha: 0.1),
                          border: Border.all(
                            color: Theme.of(context)
                                .colorScheme
                                .primary
                                .withValues(alpha: 0.3),
                            width: 2,
                          ),
                        ),
                        child: profile.imagePath != null &&
                                _imageFileExists(profile.imagePath!)
                            ? ClipOval(
                                child: Image.file(
                                  File(profile.imagePath!),
                                  width: 20.w,
                                  height: 20.w,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomIconWidget(
                                    iconName: 'camera_alt',
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    size: 24,
                                  ),
                                  SizedBox(height: 0.5.h),
                                  Text(
                                    'Add Photo',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),
                  SizedBox(height: 2.h),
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
                  ),
                  SizedBox(height: 2.h),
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
                  SizedBox(height: 3.h),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text('Cancel'),
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            if (nameController.text.trim().isNotEmpty) {
                              final updatedProfile = profile.copyWith(
                                name: nameController.text.trim(),
                                relationship:
                                    relationshipController.text.trim(),
                                age: ageController.text.trim(),
                                imagePath: profile
                                    .imagePath, // Preserve the original image path
                              );

                              final bloc = context.read<UserProfileBloc>();
                              final state = bloc.state;
                              int profileIndex = state.userProfiles
                                  .indexWhere((p) => p.name == profile.name);

                              if (profileIndex != -1) {
                                bloc.add(UpdateUserProfileEvent(
                                    profileIndex, updatedProfile));
                              }

                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Profile updated successfully'),
                                  backgroundColor:
                                      Theme.of(context).colorScheme.tertiary,
                                ),
                              );
                            }
                          },
                          child: Text('Save'),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  static void _showImagePickerOptions(
      BuildContext context, UserProfile profile) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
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
                SizedBox(height: 3.h),
                Text(
                  'Select Profile Photo',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                SizedBox(height: 3.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildImageOption(
                      context,
                      'Camera',
                      'camera_alt',
                      () => _pickImageFromCamera(context, profile),
                    ),
                    _buildImageOption(
                      context,
                      'Gallery',
                      'photo_library',
                      () => _pickImageFromGallery(context, profile),
                    ),
                  ],
                ),
                SizedBox(height: 3.h),
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('Cancel'),
                ),
                SizedBox(height: 2.h),
              ],
            ),
          ),
        );
      },
    );
  }

  static Widget _buildImageOption(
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
              size: 32,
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

  static Future<void> _pickImageFromCamera(
      BuildContext context, UserProfile profile) async {
    Navigator.pop(context); // Close the options dialog
    final picker = ImagePicker();
    try {
      final XFile? image = await picker.pickImage(source: ImageSource.camera);

      if (image != null) {
        _updateProfileImage(context, image.path, profile);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error selecting image: $e'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  static Future<void> _pickImageFromGallery(
      BuildContext context, UserProfile profile) async {
    Navigator.pop(context); // Close the options dialog
    final picker = ImagePicker();
    try {
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);

      if (image != null) {
        _updateProfileImage(context, image.path, profile);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error selecting image: $e'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  static void _updateProfileImage(
      BuildContext context, String? imagePath, UserProfile profile) async {
    final bloc = context.read<UserProfileBloc>();
    final state = bloc.state;

    // Validate that the image path is not null and file exists before updating
    if (imagePath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('No image selected'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
      return;
    }

    try {
      final file = File(imagePath);
      if (!await file.exists()) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Image file not found'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
        return;
      }

      // Find the index of the profile in the list
      int profileIndex =
          state.userProfiles.indexWhere((p) => p.name == profile.name);

      if (profileIndex != -1) {
        final updatedProfile =
            state.userProfiles[profileIndex].copyWith(imagePath: imagePath);
        bloc.add(UpdateUserProfileEvent(profileIndex, updatedProfile));

        // If this is the current active profile, also update it separately
        if (profileIndex == state.userProfiles.indexOf(state.userProfile)) {
          bloc.add(UpdateProfileImageFromPathEvent(
              imagePath)); // imagePath is guaranteed non-null here
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Profile photo updated successfully'),
            backgroundColor: Theme.of(context).colorScheme.tertiary,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error updating profile photo: $e'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  static void _showImagePickerOptionsForNewProfile(
    BuildContext context,
    StateSetter setState,
    Function(String imagePath) onImageSelected,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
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
                SizedBox(height: 3.h),
                Text(
                  'Select Profile Photo',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                SizedBox(height: 3.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildImageOption(
                      context,
                      'Camera',
                      'camera_alt',
                      () => _pickImageFromCameraForNewProfile(
                          context, setState, onImageSelected),
                    ),
                    _buildImageOption(
                      context,
                      'Gallery',
                      'photo_library',
                      () => _pickImageFromGalleryForNewProfile(
                          context, setState, onImageSelected),
                    ),
                  ],
                ),
                SizedBox(height: 3.h),
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('Cancel'),
                ),
                SizedBox(height: 2.h),
              ],
            ),
          ),
        );
      },
    );
  }

  static Future<void> _pickImageFromCameraForNewProfile(
    BuildContext context,
    StateSetter setState,
    Function(String imagePath) onImageSelected,
  ) async {
    Navigator.pop(context); // Close the options dialog
    final picker = ImagePicker();
    try {
      final XFile? image = await picker.pickImage(source: ImageSource.camera);

      if (image != null) {
        onImageSelected(image.path);
      }
    } catch (e) {
      Navigator.of(context).pop(); // Close the modal if still open
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error selecting image: $e'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  static Future<void> _pickImageFromGalleryForNewProfile(
    BuildContext context,
    StateSetter setState,
    Function(String imagePath) onImageSelected,
  ) async {
    Navigator.pop(context); // Close the options dialog
    final picker = ImagePicker();
    try {
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);

      if (image != null) {
        onImageSelected(image.path);
      }
    } catch (e) {
      Navigator.of(context).pop(); // Close the modal if still open
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error selecting image: $e'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  static void _showDeleteProfileDialog(
      BuildContext context, int index, String name) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Delete Profile',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.error,
                ),
          ),
          content: Text(
            'Are you sure you want to delete the profile "$name"? This action cannot be undone.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                context
                    .read<UserProfileBloc>()
                    .add(RemoveUserProfileEvent(index));
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Profile deleted successfully'),
                    backgroundColor: Theme.of(context).colorScheme.error,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
              child: Text('Delete'),
            ),
          ],
        );
      },
    );
  }
}
