import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:mtt_care_giver_assistant/services/local/notification_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../presentation/notifications/notification_screen.dart';
import '../../repositories/medication_repository.dart';
import '../../services/local/alarm_api.dart';
import 'medication_event.dart';
import 'medication_state.dart';

class MedicationBloc extends Bloc<MedicationEvent, MedicationState> {
  final MedicationRepository medicationRepository;

  MedicationBloc(this.medicationRepository) : super(const MedicationState()) {
    on<LoadMedications>(_loadMedications);
    on<AddMedication>(_addMedication);
    on<UpdateMedication>(_updateMedication);
    on<UpdateMedicationStatus>(_updateMedicationStatus);
    on<DeleteMedication>(_deleteMedication);
    on<ScheduleMedicationNotifications>(_scheduleNotifications);

    // ---- FIXED reminder handler ----
    on<SetMedicationReminder>(_setMedicationReminder);
  }

  // ----------------------------------------------------
  // FIXED: Set Medication Reminder
  // ----------------------------------------------------
  Future<void> _setMedicationReminder(
    SetMedicationReminder event,
    Emitter emit,
  ) async {
    final data = event.data;
    final service = NotificationService.getInstance();

    // Save reminder to DB
    await medicationRepository.saveReminder(data);

    final customTimes = data['customTimes'] as Map<String, dynamic>? ?? {};
    final selectedSlots = data['timeSlots'] as List;

    for (final slot in selectedSlots) {
      String timeText;

      // if custom time is set, use it
      if (customTimes.containsKey(slot)) {
        timeText = customTimes[slot]; // e.g. "08:30"
      } else {
        // Default times
        timeText = _defaultTimes[slot] ?? "08:00";
      }

      // Convert "HH:mm"
      final hour = int.parse(timeText.split(':')[0]);
      final minute = int.parse(timeText.split(':')[1]);

      final scheduledTime = _buildTZDateTime(hour, minute);

      final notificationId = (data['id'] * 10 + _slotIndex(slot)) & 0x7FFFFFFF;

      await service.scheduleMedicationNotification(
        data,
        id: notificationId,
        title: "Medication Reminder",
        body: "Time to take ${data['name']} ($slot)",
        scheduledTime: scheduledTime,
        playSound: true,
        enableVibration: true,
      );
    }

    add(LoadMedications());
  }

  // Build TZ time using flutter_timezone
  tz.TZDateTime _buildTZDateTime(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );

    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }

    return scheduled;
  }

  // ----------------------------------------------------
  // Load Medications
  // ----------------------------------------------------
  Future<void> _loadMedications(
    LoadMedications event,
    Emitter emit,
  ) async {
    emit(state.copyWith(loading: true));

    final meds = await _fetchMedicationsFromDB();

    emit(state.copyWith(
      medications: meds,
      loading: false,
    ));

    add(ScheduleMedicationNotifications());
  }

  // ----------------------------------------------------
  // Add Medication
  // ----------------------------------------------------
  Future<void> _addMedication(AddMedication event, Emitter emit) async {
    final updated = [...state.medications, event.medication];

    emit(state.copyWith(medications: updated));
    await _saveToDB(updated);

    add(ScheduleMedicationNotifications());
  }

  // ----------------------------------------------------
  // Update Medication
  // ----------------------------------------------------
  Future<void> _updateMedication(
    UpdateMedication event,
    Emitter emit,
  ) async {
    final updated = state.medications.map((med) {
      if (med['id'] == event.id) {
        return {...med, ...event.updatedData};
      }
      return med;
    }).toList();

    emit(state.copyWith(medications: updated));
    await _saveToDB(updated);

    add(ScheduleMedicationNotifications());
  }

  // ----------------------------------------------------
  // Update Medication Status (Taken/Skipped)
  // ----------------------------------------------------
  Future<void> _updateMedicationStatus(
    UpdateMedicationStatus event,
    Emitter emit,
  ) async {
    final updated = state.medications.map((med) {
      if (med['id'] == event.id) {
        // For medications with time slots (normal medications)
        if (med.containsKey('timeSlots') && med['timeSlots'] is List && event.timeSlot != null) {
          // Create a copy of the medication
          final updatedMed = {...med};

          // Initialize takenSlots if it doesn't exist
          if (updatedMed['takenSlots'] == null) {
            updatedMed['takenSlots'] = <String, bool>{};
          }

          // Update the specific time slot status
          (updatedMed['takenSlots'] as Map<String, bool>)[event.timeSlot!] = event.taken;

          return updatedMed;
        }
        // For simple reminders without time slots
        else {
          return {...med, 'taken': event.taken};
        }
      }
      return med;
    }).toList();

    emit(state.copyWith(medications: updated));
    await _saveToDB(updated);
  }

  // ----------------------------------------------------
  // Delete Medication
  // ----------------------------------------------------
  Future<void> _deleteMedication(
    DeleteMedication event,
    Emitter emit,
  ) async {
    final service = NotificationService.getInstance();

    // find medication to get its time slots
    final med = state.medications.firstWhere(
      (m) => m['id'] == event.id,
      orElse: () => {},
    );

    if (med.isNotEmpty) {
      final timeSlots = (med['timeSlots'] as List?) ?? [];

      // every time slot corresponds to a notification
      for (final slot in timeSlots) {
        final notifId = (event.id * 10 + _slotIndex(slot)) & 0x7FFFFFFF;

        try {
          await service.cancelNotification(notifId);
          debugPrint("🔕 Notification cancelled → $notifId");
        } catch (e) {
          debugPrint("❌ Cancel error for $notifId → $e");
        }
      }
    }

    // remove medication from state
    final updated =
        state.medications.where((med) => med['id'] != event.id).toList();

    emit(state.copyWith(medications: updated));
    await _saveToDB(updated);

    // reschedule notifications
    add(ScheduleMedicationNotifications());
  }

  // ----------------------------------------------------
  // Schedule Notifications for all medications
  // ----------------------------------------------------
  Future<void> _scheduleNotifications(
    ScheduleMedicationNotifications event,
    Emitter emit,
  ) async {
    final service = NotificationService.getInstance();

    for (final medication in state.medications) {
      if (medication['id'] == null) continue;

      // StartDate ও EndDate ধরে রাখতে চাইলে
      final startDate = DateTime.parse(medication['startDate']);
      final endDate = DateTime.parse(medication['endDate']);

      for (final slot in (medication['timeSlots'] as List)) {
        // Get custom time if available
        final rawTime =
            (medication['customTimes']?[slot]) ?? _defaultTimes[slot]!;

        final hour = int.parse(rawTime.split(':')[0]);
        final minute = int.parse(rawTime.split(':')[1]);

        // FlutterLocalNotification scheduled time
        final scheduled = _buildTZDateTime(hour, minute);

        final baseId = medication['id'] ?? 0;
        final id = (baseId * 10 + _slotIndex(slot)) & 0x7FFFFFFF;

        // -------------------------------
        // 1️⃣ Schedule Flutter notification
        // -------------------------------
        await service.scheduleMedicationNotification(
          medication,
          id: id,
          title: "Medication Reminder",
          body: "Time to take ${medication['name']} (${medication['dosage']})",
          scheduledTime: scheduled,
          playSound: true,
          enableVibration: medication['isVibrateEnabled'] ?? false,
          payload: jsonEncode({
            "id": medication['id'],
            "name": medication['name'],
            "slot": slot,
            "time": rawTime,
            "dosage": medication['dosage'],
          }),
        );
      }
    }

    emit(state.copyWith(notificationScheduled: true));
  }

  // Default times
  final Map<String, String> _defaultTimes = {
    'Morning': '08:00',
    'Afternoon': '13:00',
    'Evening': '18:00',
    'Night': '22:00',
  };

  int _slotIndex(String slot) {
    switch (slot) {
      case 'Morning':
        return 1;
      case 'Afternoon':
        return 2;
      case 'Evening':
        return 3;
      case 'Night':
        return 4;
      default:
        return 0;
    }
  }

  Future<List<Map<String, dynamic>>> _fetchMedicationsFromDB() async {
    return await medicationRepository.loadReminders();
  }

  Future<void> _saveToDB(List<Map<String, dynamic>> meds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      MedicationRepository.REMINDERS_KEY,
      jsonEncode(meds),
    );
  }

  void onSelectNotification(NotificationResponse response) async {
    final payload = response.payload;
    if (payload != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("last_triggered_medication", payload);

      Navigator.of(navigatorKey.currentContext!).push(
        MaterialPageRoute(
          builder: (context) => const NotificationScreen(),
        ),
      );
    }
  }
}
