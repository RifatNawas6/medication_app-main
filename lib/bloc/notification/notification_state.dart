part of 'notification_bloc.dart';

class NotificationState {
  final List<Map<String, dynamic>> notifications;
  final int unreadCount;

  NotificationState({required this.notifications, required this.unreadCount});

  factory NotificationState.initial() =>
      NotificationState(notifications: [], unreadCount: 0);

  NotificationState copyWith({
    List<Map<String, dynamic>>? notifications,
    int? unreadCount,
  }) =>
      NotificationState(
        notifications: notifications ?? this.notifications,
        unreadCount: unreadCount ?? this.unreadCount,
      );
}
