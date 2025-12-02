import 'package:flutter/material.dart';

class AddMedicationState {
  final String medicationName;
  final String dosage;
  final String? medicineType;
  final List<String> selectedTimeSlots;
  final Map<String, TimeOfDay> customTimes;
  final String whenToEat;
  final DateTime startDate;
  final DateTime endDate;
  final String notificationOption;
  final bool isDefaultOption;
  final bool isVibrateEnabled;
  final bool isRingtoneSectionExpanded;
  final bool isWhenSectionExpanded;
  final bool isDosageTimesExpanded;
  final bool isSpeakTitleEnabled;
  final bool isRecording;
  final String selectedRingtone;
  final String? recordedFilePath;

  /// ⭐ ADD THIS FIELD FOR SUGGESTIONS
  final List<String> medicineSuggestions;

  AddMedicationState({
    this.medicationName = "",
    this.dosage = "",
    this.medicineType,
    this.selectedTimeSlots = const [],
    this.customTimes = const {},
    this.whenToEat = "Before eating",
    DateTime? startDate,
    DateTime? endDate,
    this.notificationOption = "Alarm and Notification",
    this.isDefaultOption = true,
    this.isVibrateEnabled = true,
    this.isRingtoneSectionExpanded = false,
    this.isWhenSectionExpanded = false,
    this.isDosageTimesExpanded = false,
    this.isSpeakTitleEnabled = false,
    this.isRecording = false,
    this.selectedRingtone = "Default Ringtone",
    this.recordedFilePath,

    /// ⭐ DEFAULT EMPTY LIST
    this.medicineSuggestions = const [],
  })  : startDate = startDate ?? DateTime.now(),
        endDate = endDate ?? DateTime.now().add(const Duration(days: 1));

  AddMedicationState copyWith({
    String? medicationName,
    String? dosage,
    String? medicineType,
    List<String>? selectedTimeSlots,
    Map<String, TimeOfDay>? customTimes,
    String? whenToEat,
    DateTime? startDate,
    DateTime? endDate,
    String? notificationOption,
    bool? isDefaultOption,
    bool? isVibrateEnabled,
    bool? isRingtoneSectionExpanded,
    bool? isWhenSectionExpanded,
    bool? isDosageTimesExpanded,
    bool? isSpeakTitleEnabled,
    bool? isRecording,
    String? selectedRingtone,
    String? recordedFilePath,

    /// ⭐ COPYWITH SUPPORT FOR SUGGESTIONS
    List<String>? medicineSuggestions,
  }) =>
      AddMedicationState(
        medicationName: medicationName ?? this.medicationName,
        dosage: dosage ?? this.dosage,
        medicineType: medicineType ?? this.medicineType,
        selectedTimeSlots: selectedTimeSlots ?? this.selectedTimeSlots,
        customTimes: customTimes ?? this.customTimes,
        whenToEat: whenToEat ?? this.whenToEat,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        notificationOption: notificationOption ?? this.notificationOption,
        isDefaultOption: isDefaultOption ?? this.isDefaultOption,
        isVibrateEnabled: isVibrateEnabled ?? this.isVibrateEnabled,
        isRingtoneSectionExpanded:
            isRingtoneSectionExpanded ?? this.isRingtoneSectionExpanded,
        isWhenSectionExpanded:
            isWhenSectionExpanded ?? this.isWhenSectionExpanded,
        isDosageTimesExpanded:
            isDosageTimesExpanded ?? this.isDosageTimesExpanded,
        isSpeakTitleEnabled: isSpeakTitleEnabled ?? this.isSpeakTitleEnabled,
        isRecording: isRecording ?? this.isRecording,
        selectedRingtone: selectedRingtone ?? this.selectedRingtone,
        recordedFilePath: recordedFilePath ?? this.recordedFilePath,

        /// ⭐ COPY UPDATED VALUE
        medicineSuggestions: medicineSuggestions ?? this.medicineSuggestions,
      );
}
