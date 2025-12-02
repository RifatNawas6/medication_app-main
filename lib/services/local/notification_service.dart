import 'dart:convert';

import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:android_intent_plus/android_intent.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:mtt_care_giver_assistant/services/local/alarm_callback.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:device_info_plus/device_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../bloc/notification/notification_bloc.dart';

@pragma('vm:entry-point')
void notificationTapBackground(NotificationResponse response) {
  _openAlarmScreen();
}

class NotificationService {
  // Singleton
  static NotificationService? _instance;
  static NotificationService getInstance() {
    _instance ??= NotificationService._internal();
    return _instance!;
  }

  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  bool _initDone = false;

  // -------------------------------------------------------------------------
  // CHECK + REQUEST EXACT ALARM PERMISSION (Android 12+)
  // -------------------------------------------------------------------------
  Future<bool> requestExactAlarmPermission() async {
    final androidInfo = await DeviceInfoPlugin().androidInfo;
    if (androidInfo.version.sdkInt < 31) return true;

    if (await Permission.scheduleExactAlarm.isGranted) return true;

    final status = await Permission.scheduleExactAlarm.request();
    if (status.isGranted) return true;

    await _openExactAlarmSettings();
    return false;
  }

  Future<void> _openExactAlarmSettings() async {
    final intent = AndroidIntent(
      action: 'android.settings.REQUEST_SCHEDULE_EXACT_ALARM',
    );
    await intent.launch();
  }

  Future<void> askNotificationPermission() async {
    final android = await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    final ios = await _plugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);

    debugPrint("Android permission: $android");
    debugPrint("iOS permission: $ios");
  }

  Future<void> scheduleAlarm(DateTime dateTime) async {
    final int id = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    await AndroidAlarmManager.oneShotAt(
      dateTime,
      id,
      alarmCallback,
      wakeup: true,
      alarmClock: false,
      exact: true,
      rescheduleOnReboot: true,
    );
  }

  Future<void> init() async {
    if (_initDone) return;

    tzdata.initializeTimeZones();
    final String localZone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(localZone));

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings();

    await _plugin.initialize(
      const InitializationSettings(android: androidInit, iOS: iosInit),
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        // Click handler
        if (response.id == 999) {
          _openAlarmScreen();
        } else {
          navigatorKey.currentState?.pushNamed("/notification-screen");
        }
      },
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
    );

    final androidSpecific = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await androidSpecific?.createNotificationChannel(
      const AndroidNotificationChannel(
        'alarm_channel',
        'Alarm Notifications',
        description: 'Full screen alarm notifications.',
        importance: Importance.max,
        playSound: true,
        sound: RawResourceAndroidNotificationSound('alarm'),
      ),
    );

    _initDone = true;
  }

  int _generateId() => DateTime.now().millisecondsSinceEpoch ~/ 1000;

  // -------------------------------------------------------------------------
  // Medication Notification (Trigger auto add)
  // -------------------------------------------------------------------------
  Future<int> scheduleMedicationNotification(
    Map<String, dynamic> medication, {
    int? id,
    required String title,
    required String body,
    required tz.TZDateTime scheduledTime,
    bool playSound = true,
    bool enableVibration = false,
    String? payload,
  }) async {
    await init();

    final int nid = id ?? _generateId();

    final androidDetails = AndroidNotificationDetails(
      'alarm_channel',
      'Medication Reminders',
      channelDescription: 'Reminder notifications for medicines',
      importance: Importance.max,
      priority: Priority.high,
      fullScreenIntent: true,
      playSound: playSound,
      sound: RawResourceAndroidNotificationSound('alarm'),
      enableVibration: enableVibration,
      category: AndroidNotificationCategory.alarm,
    );

    final iosDetails = DarwinNotificationDetails(presentSound: playSound);
    final platformDetails =
        NotificationDetails(android: androidDetails, iOS: iosDetails);

    final finalPayload = payload ??
        jsonEncode({
          "id": nid,
          "name": medication["name"],
          "slot": medication["slot"] ?? "--",
          "time": scheduledTime.toString(),
        });

    await _plugin.zonedSchedule(
      nid,
      title,
      body,
      scheduledTime,
      platformDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: finalPayload,
      androidAllowWhileIdle: true,
    );

    // 🔥 Auto add to Bloc when notification actually triggers
    _addNotificationAtTrigger(medication, nid, scheduledTime);

    return nid;
  }

  void _addNotificationAtTrigger(Map<String, dynamic> medication, int id,
      tz.TZDateTime scheduledTime) async {
    final delay = scheduledTime.difference(DateTime.now());
    if (delay.isNegative) return;

    Future.delayed(delay, () async {
      final prefs = await SharedPreferences.getInstance();

      // Load existing notifications from SharedPreferences
      final String? savedJson = prefs.getString('notifications');
      List<Map<String, dynamic>> savedNotifications = [];
      if (savedJson != null) {
        savedNotifications =
            List<Map<String, dynamic>>.from(jsonDecode(savedJson));
      }

      // Prevent duplicate
      final exists = savedNotifications.any((n) => n['id'] == id);
      if (!exists) {
        final newNotification = {
          "id": id,
          "name": medication["name"],
          "slot": medication["slot"] ?? "--",
          "time": scheduledTime.toString(),
        };

        // Save to SharedPreferences
        savedNotifications.add(newNotification);
        await prefs.setString('notifications', jsonEncode(savedNotifications));

        // Update Bloc
        final context = navigatorKey.currentContext;
        if (context != null) {
          final bloc = BlocProvider.of<NotificationBloc>(context);
          bloc.add(AddIncomingNotification(newNotification));
        }
      }
    });
  }

  Future<void> cancelNotification(int id) async {
    await init();
    await _plugin.cancel(id);
  }
}

// -------------------------------------------------------------------------
// Notification Click Handler
// -------------------------------------------------------------------------
Future<void> onNotificationClick(NotificationResponse response) async {
  navigatorKey.currentState?.pushNamed("/notification-screen");
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void _openAlarmScreen() {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    navigatorKey.currentState?.pushNamed('/alarm-ringing');
  });
}
