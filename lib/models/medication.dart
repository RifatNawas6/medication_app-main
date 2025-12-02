class Medication {
  final int? id;
  final String name;
  final String dosage;
  final String medicineType;
  final List<String> timeSlots;
  final Map<String, String>? customTimes; // Custom times for each time slot (format: "HH:mm")
  final int days; // Number of days for the medication schedule
  final String whenToEat;
  final DateTime startDate;
  final DateTime endDate;
  final String notificationOption;
  final bool isDefaultOption;
  final bool isVibrateEnabled;
  final String selectedRingtone;
  final String? localRingtonePath;
  final bool isSpeakTitleEnabled; // New property for speak title feature
  final String? recordedVoicePath; // New property for recorded voice
  final DateTime createdAt;

  Medication({
    this.id,
    required this.name,
    required this.dosage,
    required this.medicineType,
    required this.timeSlots,
    this.customTimes,
    this.days = 1, // Default to 1 day
    String? whenToEat,
    DateTime? startDate,
    DateTime? endDate,
    String? notificationOption,
    this.isDefaultOption = true,
    this.isVibrateEnabled = true,
    String? selectedRingtone,
    this.localRingtonePath,
    this.isSpeakTitleEnabled = false, // Default to false
    this.recordedVoicePath,
    DateTime? createdAt,
  })  : whenToEat = whenToEat ?? 'Before eating',
        startDate = startDate ?? DateTime.now(),
        endDate = endDate ?? DateTime.now().add(const Duration(days: 1)),
        notificationOption = notificationOption ?? 'Alarm and Notification',
        selectedRingtone = selectedRingtone ?? 'Default Ringtone',
        createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'dosage': dosage,
      'medicineType': medicineType,
      'timeSlots': timeSlots.join(','),
      'customTimes': customTimes != null ? _mapToString(customTimes!) : null,
      'days': days,
      'whenToEat': whenToEat,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'notificationOption': notificationOption,
      'isDefaultOption': isDefaultOption ? 1 : 0,
      'isVibrateEnabled': isVibrateEnabled ? 1 : 0,
      'selectedRingtone': selectedRingtone,
      'localRingtonePath': localRingtonePath,
      'isSpeakTitleEnabled': isSpeakTitleEnabled ? 1 : 0, // New property
      'recordedVoicePath': recordedVoicePath, // New property
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Medication.fromMap(Map<String, dynamic> map) {
    // Handle empty timeSlots string
    List<String> timeSlotsList = [];
    final timeSlotsString = map['timeSlots'] as String;
    if (timeSlotsString.isNotEmpty) {
      timeSlotsList = timeSlotsString.split(',');
    }
    
    return Medication(
      id: map['id'] as int?,
      name: map['name'] as String,
      dosage: map['dosage'] as String,
      medicineType: map['medicineType'] as String,
      timeSlots: timeSlotsList,
      customTimes: map['customTimes'] != null ? _stringToMap(map['customTimes'] as String) : null,
      days: map['days'] as int? ?? 1, // Default to 1 day
      whenToEat: map['whenToEat'] as String? ?? 'Before eating',
      startDate: DateTime.parse(map['startDate'] as String),
      endDate: DateTime.parse(map['endDate'] as String),
      notificationOption: map['notificationOption'] as String? ?? 'Alarm and Notification',
      isDefaultOption: (map['isDefaultOption'] as int?) == 1,
      isVibrateEnabled: (map['isVibrateEnabled'] as int?) == 1,
      selectedRingtone: map['selectedRingtone'] as String? ?? 'Default Ringtone',
      localRingtonePath: map['localRingtonePath'] as String?,
      isSpeakTitleEnabled: (map['isSpeakTitleEnabled'] as int?) == 1, // New property
      recordedVoicePath: map['recordedVoicePath'] as String?, // New property
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  Medication copyWith({
    int? id,
    String? name,
    String? dosage,
    String? medicineType,
    List<String>? timeSlots,
    Map<String, String>? customTimes,
    int? days,
    String? whenToEat,
    DateTime? startDate,
    DateTime? endDate,
    String? notificationOption,
    bool? isDefaultOption,
    bool? isVibrateEnabled,
    String? selectedRingtone,
    String? localRingtonePath,
    bool? isSpeakTitleEnabled, // New property
    String? recordedVoicePath, // New property
    DateTime? createdAt,
  }) {
    return Medication(
      id: id ?? this.id,
      name: name ?? this.name,
      dosage: dosage ?? this.dosage,
      medicineType: medicineType ?? this.medicineType,
      timeSlots: timeSlots ?? this.timeSlots,
      customTimes: customTimes ?? this.customTimes,
      days: days ?? this.days,
      whenToEat: whenToEat ?? this.whenToEat,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      notificationOption: notificationOption ?? this.notificationOption,
      isDefaultOption: isDefaultOption ?? this.isDefaultOption,
      isVibrateEnabled: isVibrateEnabled ?? this.isVibrateEnabled,
      selectedRingtone: selectedRingtone ?? this.selectedRingtone,
      localRingtonePath: localRingtonePath ?? this.localRingtonePath,
      isSpeakTitleEnabled: isSpeakTitleEnabled ?? this.isSpeakTitleEnabled, // New property
      recordedVoicePath: recordedVoicePath ?? this.recordedVoicePath, // New property
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // Helper method to convert map to string for storage
  static String _mapToString(Map<String, String> map) {
    final entries = map.entries.map((e) => '${e.key}:${e.value}').join(',');
    return entries;
  }

  // Helper method to convert string to map from storage
  static Map<String, String> _stringToMap(String str) {
    final map = <String, String>{};
    if (str.isNotEmpty) {
      final entries = str.split(',');
      for (final entry in entries) {
        final parts = entry.split(':');
        if (parts.length == 2) {
          map[parts[0]] = parts[1];
        }
      }
    }
    return map;
  }
}