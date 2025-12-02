import 'package:flutter_local_notifications/flutter_local_notifications.dart';

@pragma('vm:entry-point')
void alarmCallback() async {
  final plugin = FlutterLocalNotificationsPlugin();

  const android = AndroidNotificationDetails(
    'alarm_channel',
    'Alarm',
    importance: Importance.max,
    priority: Priority.high,
    playSound: true,
    sound: RawResourceAndroidNotificationSound('alarm'),
    enableVibration: true,
    category: AndroidNotificationCategory.alarm,
  );

  await plugin.show(
    888,
    "Alarm!",
    "It's time!",
    NotificationDetails(android: android),
  );
}
