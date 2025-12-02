import 'package:equatable/equatable.dart';

abstract class MedicationEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

/// Load all saved medications
class LoadMedications extends MedicationEvent {}

/// Add a medication
class AddMedication extends MedicationEvent {
  final Map<String, dynamic> medication;
  AddMedication(this.medication);

  @override
  List<Object?> get props => [medication];
}

/// Update existing medication
class UpdateMedication extends MedicationEvent {
  final int id;
  final Map<String, dynamic> updatedData;

  UpdateMedication(this.id, this.updatedData);

  @override
  List<Object?> get props => [id, updatedData];
}

/// Delete a medication
class DeleteMedication extends MedicationEvent {
  final int id;

  DeleteMedication(this.id);

  @override
  List<Object?> get props => [id];
}

class SetMedicationReminder extends MedicationEvent {
  final Map<String, dynamic> data;
  SetMedicationReminder(this.data);
}

/// Schedule all notifications after load/update/delete
class ScheduleMedicationNotifications extends MedicationEvent {}

/// Update medication status (taken/skipped)
class UpdateMedicationStatus extends MedicationEvent {
  final int id;
  final bool taken;
  final String? timeSlot;

  UpdateMedicationStatus(this.id, {required this.taken, this.timeSlot});

  @override
  List<Object?> get props => [id, taken, timeSlot];
}
