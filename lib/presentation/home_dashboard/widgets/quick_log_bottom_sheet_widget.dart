import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class QuickLogBottomSheetWidget extends StatefulWidget {
  final String logType;
  final Function(Map<String, dynamic>) onSave;

  const QuickLogBottomSheetWidget({
    super.key,
    required this.logType,
    required this.onSave,
  });

  @override
  State<QuickLogBottomSheetWidget> createState() =>
      _QuickLogBottomSheetWidgetState();
}

class _QuickLogBottomSheetWidgetState extends State<QuickLogBottomSheetWidget> {
  final TextEditingController _valueController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  String? _selectedMood;
  String? _selectedSymptom;

  final List<String> _moodOptions = [
    'Excellent',
    'Good',
    'Fair',
    'Poor',
    'Very Poor'
  ];

  final List<String> _symptomOptions = [
    'Headache',
    'Nausea',
    'Fatigue',
    'Dizziness',
    'Pain',
    'Fever',
    'Other'
  ];

  Map<String, dynamic> _getLogTypeInfo() {
    switch (widget.logType) {
      case 'blood_pressure':
        return {
          'title': 'Blood Pressure',
          'icon': 'favorite',
          'color': AppTheme.lightTheme.colorScheme.error,
          'unit': 'mmHg',
          'placeholder': 'e.g., 120/80',
        };
      case 'blood_sugar':
        return {
          'title': 'Blood Sugar',
          'icon': 'water_drop',
          'color': AppTheme.lightTheme.colorScheme.primary,
          'unit': 'mg/dL',
          'placeholder': 'e.g., 100',
        };
      case 'temperature':
        return {
          'title': 'Temperature',
          'icon': 'thermostat',
          'color': AppTheme.warningLight,
          'unit': '°F',
          'placeholder': 'e.g., 98.6',
        };
      case 'mood':
        return {
          'title': 'Mood',
          'icon': 'sentiment_satisfied',
          'color': AppTheme.lightTheme.colorScheme.tertiary,
          'unit': '',
          'placeholder': 'Select your mood',
        };
      case 'symptoms':
        return {
          'title': 'Symptoms',
          'icon': 'healing',
          'color': AppTheme.lightTheme.colorScheme.secondary,
          'unit': '',
          'placeholder': 'Select symptoms',
        };
      default:
        return {
          'title': 'Log Entry',
          'icon': 'edit',
          'color': AppTheme.lightTheme.colorScheme.primary,
          'unit': '',
          'placeholder': 'Enter value',
        };
    }
  }

  void _saveLog() {
    final logInfo = _getLogTypeInfo();
    String value = '';

    if (widget.logType == 'mood') {
      value = _selectedMood ?? '';
    } else if (widget.logType == 'symptoms') {
      value = _selectedSymptom ?? '';
    } else {
      value = _valueController.text.trim();
    }

    if (value.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please enter a value'),
          backgroundColor: AppTheme.lightTheme.colorScheme.error,
        ),
      );
      return;
    }

    final logData = {
      'type': widget.logType,
      'value': value,
      'unit': logInfo['unit'],
      'notes': _notesController.text.trim(),
      'timestamp': DateTime.now(),
    };

    widget.onSave(logData);
    Navigator.pop(context);
  }

  Widget _buildValueInput() {
    final logInfo = _getLogTypeInfo();

    if (widget.logType == 'mood') {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'How are you feeling?',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2.h),
          Wrap(
            spacing: 2.w,
            runSpacing: 1.h,
            children: _moodOptions.map((mood) {
              final isSelected = _selectedMood == mood;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedMood = mood;
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.lightTheme.colorScheme.tertiary
                        : AppTheme.lightTheme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.lightTheme.colorScheme.tertiary
                          : AppTheme.lightTheme.colorScheme.outline,
                    ),
                  ),
                  child: Text(
                    mood,
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: isSelected
                          ? AppTheme.lightTheme.colorScheme.onTertiary
                          : AppTheme.lightTheme.colorScheme.onSurface,
                      fontWeight:
                          isSelected ? FontWeight.w500 : FontWeight.w400,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      );
    } else if (widget.logType == 'symptoms') {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select your symptoms',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2.h),
          Wrap(
            spacing: 2.w,
            runSpacing: 1.h,
            children: _symptomOptions.map((symptom) {
              final isSelected = _selectedSymptom == symptom;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedSymptom = symptom;
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.lightTheme.colorScheme.secondary
                        : AppTheme.lightTheme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.lightTheme.colorScheme.secondary
                          : AppTheme.lightTheme.colorScheme.outline,
                    ),
                  ),
                  child: Text(
                    symptom,
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: isSelected
                          ? AppTheme.lightTheme.colorScheme.onSecondary
                          : AppTheme.lightTheme.colorScheme.onSurface,
                      fontWeight:
                          isSelected ? FontWeight.w500 : FontWeight.w400,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      );
    } else {
      return TextFormField(
        controller: _valueController,
        keyboardType:
            widget.logType == 'temperature' || widget.logType == 'blood_sugar'
                ? TextInputType.number
                : TextInputType.text,
        inputFormatters:
            widget.logType == 'temperature' || widget.logType == 'blood_sugar'
                ? [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))]
                : null,
        decoration: InputDecoration(
          labelText: '${logInfo['title']} ${logInfo['unit']}',
          hintText: logInfo['placeholder'],
          prefixIcon: Padding(
            padding: EdgeInsets.all(3.w),
            child: CustomIconWidget(
              iconName: logInfo['icon'],
              color: logInfo['color'],
              size: 20,
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final logInfo = _getLogTypeInfo();

    return Container(
      padding: EdgeInsets.only(
        left: 4.w,
        right: 4.w,
        top: 2.h,
        bottom: MediaQuery.of(context).viewInsets.bottom + 2.h,
      ),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(2.w),
                decoration: BoxDecoration(
                  color: (logInfo['color'] as Color).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: CustomIconWidget(
                  iconName: logInfo['icon'],
                  color: logInfo['color'],
                  size: 24,
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Text(
                  'Log ${logInfo['title']}',
                  style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: CustomIconWidget(
                  iconName: 'close',
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  size: 24,
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          _buildValueInput(),
          SizedBox(height: 3.h),
          TextFormField(
            controller: _notesController,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: 'Notes (Optional)',
              hintText: 'Add any additional notes...',
              prefixIcon: Padding(
                padding: EdgeInsets.all(3.w),
                child: CustomIconWidget(
                  iconName: 'note_add',
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  size: 20,
                ),
              ),
            ),
          ),
          SizedBox(height: 4.h),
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
                flex: 2,
                child: ElevatedButton(
                  onPressed: _saveLog,
                  child: Text('Save Log'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _valueController.dispose();
    _notesController.dispose();
    super.dispose();
  }
}
