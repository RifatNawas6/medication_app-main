import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'add_medication_event.dart';
import 'add_medication_state.dart';

class AddMedicationBloc extends Bloc<AddMedicationEvent, AddMedicationState> {
  /// 🔹 Static medicine suggestions list
  final List<String> allMedicineList = [
    'Aspirin',
    'Ibuprofen',
    'Paracetamol',
    'Amoxicillin',
    'Metformin',
  ];
  AddMedicationBloc() : super(AddMedicationState()) {
    on<UpdateDosage>((e, emit) => emit(state.copyWith(dosage: e.dosage)));

    on<UpdateMedicineType>(
        (e, emit) => emit(state.copyWith(medicineType: e.type)));

    on<ToggleTimeSlot>((e, emit) {
      final list = List<String>.from(state.selectedTimeSlots);
      if (list.contains(e.slot)) {
        list.remove(e.slot);
      } else {
        list.add(e.slot);
      }
      emit(state.copyWith(selectedTimeSlots: list));
    });

    on<SetCustomTime>((e, emit) {
      final map = Map<String, TimeOfDay>.from(state.customTimes);
      map[e.slot] = e.time;
      emit(state.copyWith(customTimes: map));
    });

    on<UpdateWhenToEat>((e, emit) => emit(state.copyWith(whenToEat: e.value)));

    on<UpdateStartDate>((e, emit) => emit(state.copyWith(startDate: e.date)));

    on<UpdateEndDate>((e, emit) => emit(state.copyWith(endDate: e.date)));

    on<UpdateNotificationOption>(
        (e, emit) => emit(state.copyWith(notificationOption: e.option)));

    on<ToggleDefaultOption>(
        (e, emit) => emit(state.copyWith(isDefaultOption: e.value)));

    on<ToggleVibration>(
        (e, emit) => emit(state.copyWith(isVibrateEnabled: e.value)));

    on<ToggleRingtoneSection>((e, emit) => emit(state.copyWith(
        isRingtoneSectionExpanded: !state.isRingtoneSectionExpanded)));

    on<ToggleWhenSection>((e, emit) => emit(
        state.copyWith(isWhenSectionExpanded: !state.isWhenSectionExpanded)));

    on<ToggleDosageTimesSection>((e, emit) => emit(
        state.copyWith(isDosageTimesExpanded: !state.isDosageTimesExpanded)));

    on<ToggleSpeakTitle>(
        (e, emit) => emit(state.copyWith(isSpeakTitleEnabled: e.value)));

    on<SetRecording>((e, emit) => emit(state.copyWith(isRecording: e.value)));

    on<SelectRingtone>(
        (e, emit) => emit(state.copyWith(selectedRingtone: e.name)));

    on<SaveRecordedFile>(
        (e, emit) => emit(state.copyWith(recordedFilePath: e.path)));
    on<UpdateMedicationName>((event, emit) {
      List<String> filtered = [];

      if (event.name.isNotEmpty) {
        filtered = allMedicineList
            .where((m) => m.toLowerCase().contains(event.name.toLowerCase()))
            .toList();
      }

      emit(state.copyWith(
        medicationName: event.name,
        medicineSuggestions: filtered,
      ));
    });

    on<ClearSuggestions>((event, emit) {
      emit(state.copyWith(medicineSuggestions: []));
    });
    on<SelectTimeForSlot>((e, emit) async {});
  }
}
