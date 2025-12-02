import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/app_export.dart';

class ProfileForm extends StatefulWidget {
  final String profileType;
  final Map<String, dynamic>? initialData;
  final Function(Map<String, dynamic>) onFormChanged;

  const ProfileForm({
    super.key,
    required this.profileType,
    this.initialData,
    required this.onFormChanged,
  });

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _emergencyContactController =
      TextEditingController();
  final TextEditingController _medicalConditionsController =
      TextEditingController();

  String? _selectedRelationship;
  String? _profileImagePath;
  bool _showOptionalFields = false;
  final ImagePicker _picker = ImagePicker();

  final List<String> _relationships = [
    'Parent',
    'Spouse',
    'Child',
    'Sibling',
    'Friend',
    'Other Family Member',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_updateForm);
    _ageController.addListener(_updateForm);
    _emergencyContactController.addListener(_updateForm);
    _medicalConditionsController.addListener(_updateForm);

    // Initialize with initial data if provided
    if (widget.initialData != null) {
      final data = widget.initialData!;
      if (data['name'] != null) {
        _nameController.text = data['name'];
      }
      if (data['relationship'] != null) {
        _selectedRelationship = data['relationship'];
      }
      if (data['age'] != null) {
        _ageController.text = data['age'];
      }
      if (data['emergencyContact'] != null) {
        _emergencyContactController.text = data['emergencyContact'];
      }
      if (data['medicalConditions'] != null) {
        _medicalConditionsController.text = data['medicalConditions'];
      }
      if (data['profileImage'] != null) {
        _profileImagePath = data['profileImage'];
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _emergencyContactController.dispose();
    _medicalConditionsController.dispose();
    super.dispose();
  }

  void _updateForm() {
    final formData = {
      'name': _nameController.text,
      'relationship': _selectedRelationship,
      'age': _ageController.text,
      'emergencyContact': _emergencyContactController.text,
      'medicalConditions': _medicalConditionsController.text,
      'profileImage': _profileImagePath,
      'isValid': _isFormValid(),
    };
    widget.onFormChanged(formData);
  }

  bool _isFormValid() {
    if (_nameController.text.trim().isEmpty) return false;
    if (widget.profileType == 'someone_else' && _selectedRelationship == null) {
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildProfileImageSection(),
        SizedBox(height: 3.h),
        _buildNameField(),
        SizedBox(height: 2.h),
        if (widget.profileType == 'someone_else' ||
            widget.profileType == 'both')
          _buildRelationshipField(),
        if (widget.profileType == 'someone_else' ||
            widget.profileType == 'both')
          SizedBox(height: 2.h),
        _buildOptionalFieldsToggle(),
        if (_showOptionalFields) ...[
          SizedBox(height: 2.h),
          _buildAgeField(),
          SizedBox(height: 2.h),
          _buildMedicalConditionsField(),
          SizedBox(height: 2.h),
          _buildEmergencyContactField(),
        ],
      ],
    );
  }

  Widget _buildProfileImageSection() {
    return Center(
      child: GestureDetector(
        onTap: _showImagePickerOptions,
        child: Container(
          width: 30.w,
          height: 30.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color:
                AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1),
            border: Border.all(
              color: AppTheme.lightTheme.colorScheme.primary
                  .withValues(alpha: 0.3),
              width: 2,
            ),
          ),
          child: _profileImagePath != null
              ? ClipOval(
                  child: CustomImageWidget(
                    imageUrl: _profileImagePath!,
                    width: 30.w,
                    height: 30.w,
                    fit: BoxFit.cover,
                  ),
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomIconWidget(
                      iconName: 'camera_alt',
                      color: AppTheme.lightTheme.colorScheme.primary,
                      size: 32,
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      'Add Photo',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildNameField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Full Name *',
          style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.lightTheme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 1.h),
        TextFormField(
          controller: _nameController,
          decoration: InputDecoration(
            hintText: 'Enter full name',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'person',
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                size: 20,
              ),
            ),
          ),
          style: AppTheme.lightTheme.textTheme.bodyLarge,
          textCapitalization: TextCapitalization.words,
        ),
      ],
    );
  }

  Widget _buildRelationshipField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Relationship *',
          style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.lightTheme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 1.h),
        DropdownButtonFormField<String>(
          initialValue: _selectedRelationship,
          decoration: InputDecoration(
            hintText: 'Select relationship',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'family_restroom',
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                size: 20,
              ),
            ),
          ),
          items: _relationships.map((relationship) {
            return DropdownMenuItem<String>(
              value: relationship,
              child: Text(relationship),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedRelationship = value;
            });
            _updateForm();
          },
          style: AppTheme.lightTheme.textTheme.bodyLarge,
        ),
      ],
    );
  }

  Widget _buildOptionalFieldsToggle() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _showOptionalFields = !_showOptionalFields;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color:
                AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          children: [
            CustomIconWidget(
              iconName: _showOptionalFields ? 'expand_less' : 'expand_more',
              color: AppTheme.lightTheme.colorScheme.primary,
              size: 24,
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                'Additional Information (Optional)',
                style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAgeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Age',
          style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.lightTheme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 1.h),
        TextFormField(
          controller: _ageController,
          decoration: InputDecoration(
            hintText: 'Enter age',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'cake',
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                size: 20,
              ),
            ),
          ),
          keyboardType: TextInputType.number,
          style: AppTheme.lightTheme.textTheme.bodyLarge,
        ),
      ],
    );
  }

  Widget _buildMedicalConditionsField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Medical Conditions',
          style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.lightTheme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 1.h),
        TextFormField(
          controller: _medicalConditionsController,
          decoration: InputDecoration(
            hintText: 'List any medical conditions',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'medical_services',
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                size: 20,
              ),
            ),
          ),
          maxLines: 3,
          style: AppTheme.lightTheme.textTheme.bodyLarge,
          textCapitalization: TextCapitalization.sentences,
        ),
      ],
    );
  }

  Widget _buildEmergencyContactField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Emergency Contact',
          style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.lightTheme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 1.h),
        TextFormField(
          controller: _emergencyContactController,
          decoration: InputDecoration(
            hintText: 'Name and phone number',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'emergency',
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                size: 20,
              ),
            ),
          ),
          style: AppTheme.lightTheme.textTheme.bodyLarge,
          textCapitalization: TextCapitalization.words,
        ),
      ],
    );
  }

  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.lightTheme.colorScheme.surface,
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
                    color: AppTheme.lightTheme.colorScheme.outline,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  'Select Profile Photo',
                  style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 3.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildImageOption(
                      'Camera',
                      'camera_alt',
                      () => _pickImage(true),
                    ),
                    _buildImageOption(
                      'Gallery',
                      'photo_library',
                      () => _pickImage(false),
                    ),
                  ],
                ),
                SizedBox(height: 3.h),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildImageOption(String title, String iconName, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 35.w,
        padding: EdgeInsets.symmetric(vertical: 3.h),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color:
                AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.3),
          ),
        ),
        child: Column(
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: AppTheme.lightTheme.colorScheme.primary,
              size: 32,
            ),
            SizedBox(height: 1.h),
            Text(
              title,
              style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _pickImage(bool fromCamera) async {
    Navigator.pop(context);

    try {
      final XFile? image = await _picker.pickImage(
        source: fromCamera ? ImageSource.camera : ImageSource.gallery,
      );

      if (image != null) {
        setState(() {
          _profileImagePath = image.path;
        });
        _updateForm();
      }
    } catch (e) {
      print('Error picking image: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error picking image'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
