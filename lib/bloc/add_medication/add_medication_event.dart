import 'package:flutter/material.dart';

abstract class AddMedicationEvent {}

class UpdateMedicationName extends AddMedicationEvent {
  final String name;
  UpdateMedicationName(this.name);
}

class ClearSuggestions extends AddMedicationEvent {}

class UpdateDosage extends AddMedicationEvent {
  final String dosage;
  UpdateDosage(this.dosage);
}

class UpdateMedicineType extends AddMedicationEvent {
  final String type;
  UpdateMedicineType(this.type);
}

class ToggleTimeSlot extends AddMedicationEvent {
  final String slot;
  ToggleTimeSlot(this.slot);
}

class SetCustomTime extends AddMedicationEvent {
  final String slot;
  final TimeOfDay time;
  SetCustomTime(this.slot, this.time);
}

class UpdateWhenToEat extends AddMedicationEvent {
  final String value;
  UpdateWhenToEat(this.value);
}

class UpdateStartDate extends AddMedicationEvent {
  final DateTime date;
  UpdateStartDate(this.date);
}

class UpdateEndDate extends AddMedicationEvent {
  final DateTime date;
  UpdateEndDate(this.date);
}

class UpdateNotificationOption extends AddMedicationEvent {
  final String option;
  UpdateNotificationOption(this.option);
}

class ToggleDefaultOption extends AddMedicationEvent {
  final bool value;
  ToggleDefaultOption(this.value);
}

class ToggleVibration extends AddMedicationEvent {
  final bool value;
  ToggleVibration(this.value);
}

class ToggleRingtoneSection extends AddMedicationEvent {}

class ToggleWhenSection extends AddMedicationEvent {}

class ToggleDosageTimesSection extends AddMedicationEvent {}

class ToggleSpeakTitle extends AddMedicationEvent {
  final bool value;
  ToggleSpeakTitle(this.value);
}

class SetRecording extends AddMedicationEvent {
  final bool value;
  SetRecording(this.value);
}

class SelectRingtone extends AddMedicationEvent {
  final String name;
  SelectRingtone(this.name);
}

class SaveRecordedFile extends AddMedicationEvent {
  final String path;
  SaveRecordedFile(this.path);
}

class SelectTimeForSlot extends AddMedicationEvent {
  final String slot;
  SelectTimeForSlot(this.slot);
}
