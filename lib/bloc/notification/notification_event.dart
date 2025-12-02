part of 'notification_bloc.dart';

abstract class NotificationEvent {}

class AddIncomingNotification {
  final Map<String, dynamic> data;
  AddIncomingNotification(this.data);
}

class RemoveNotification {
  final int id;
  RemoveNotification(this.id);
}

class MarkAllRead {
  final bool persist;
  MarkAllRead({this.persist = false});
}
