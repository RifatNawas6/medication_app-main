import 'package:equatable/equatable.dart';

class MedicationState extends Equatable {
  final List<Map<String, dynamic>> medications;
  final bool loading;
  final bool notificationScheduled;

  // ▼ NEW FIELDS FOR SUGGESTIONS
  final String medicationName;
  final List<String> medicineSuggestions;

  const MedicationState({
    this.medications = const [],
    this.loading = false,
    this.notificationScheduled = false,
    this.medicationName = '',
    this.medicineSuggestions = const [],
  });

  MedicationState copyWith({
    List<Map<String, dynamic>>? medications,
    bool? loading,
    bool? notificationScheduled,
    String? medicationName,
    List<String>? medicineSuggestions,
  }) {
    return MedicationState(
      medications: medications ?? this.medications,
      loading: loading ?? this.loading,
      notificationScheduled:
          notificationScheduled ?? this.notificationScheduled,
      medicationName: medicationName ?? this.medicationName,
      medicineSuggestions: medicineSuggestions ?? this.medicineSuggestions,
    );
  }

  @override
  List<Object?> get props => [
        medications,
        loading,
        notificationScheduled,
        medicationName,
        medicineSuggestions,
      ];
}
