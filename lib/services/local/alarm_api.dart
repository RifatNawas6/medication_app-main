import 'package:flutter/services.dart';

class AlarmApi {
  static const MethodChannel _channel = MethodChannel('alarm_channel');

  static Future<void> setAlarm(
    int id,
    DateTime scheduled, {
    bool repeatDaily = false,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    await _channel.invokeMethod('scheduleAlarm', {
      'id': id,
      'timestamp': scheduled.millisecondsSinceEpoch,
      'repeatDaily': repeatDaily,
      'startDate': startDate?.millisecondsSinceEpoch,
      'endDate': endDate?.millisecondsSinceEpoch,
    });
  }

  static Future<void> cancelAlarm(int id) async {
    await _channel.invokeMethod('cancelAlarm', {'id': id});
  }
}
