import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<dynamic, NotificationState> {
  NotificationBloc() : super(NotificationState.initial()) {
    _loadFromStorage(); // ← Load saved data

    on<AddIncomingNotification>(_onAddIncoming);
    on<RemoveNotification>(_onRemove);
    on<MarkAllRead>(_onMarkAllRead);
  }

  Future<void> _loadFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedJson = prefs.getString('notifications');
    if (savedJson != null) {
      final list = List<Map<String, dynamic>>.from(jsonDecode(savedJson));
      emit(NotificationState(
        notifications: list,
        unreadCount: list.length,
      ));
    }
  }

  Future<void> _saveToStorage(List<Map<String, dynamic>> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('notifications', jsonEncode(data));
  }

  void _onAddIncoming(AddIncomingNotification event, Emitter emit) async {
    final updated = List<Map<String, dynamic>>.from(state.notifications)
      ..add(event.data);

    await _saveToStorage(updated);

    emit(state.copyWith(
      notifications: updated,
      unreadCount: updated.length,
    ));
  }

  void _onRemove(RemoveNotification event, Emitter emit) async {
    final updated =
        state.notifications.where((n) => n["id"] != event.id).toList();

    await _saveToStorage(updated);

    emit(state.copyWith(
      notifications: updated,
      unreadCount: updated.length,
    ));
  }

  /// If event.persist == true -> write changes to storage (mark saved items read)
  /// If persist == false -> only update Bloc state (UI) and don't save (so restart recovers old unread)
  void _onMarkAllRead(MarkAllRead event, Emitter emit) async {
    if (event.persist) {
      // persist: mark every item read and save to prefs
      final updated = state.notifications.map((n) {
        final m = Map<String, dynamic>.from(n);
        m['read'] = true;
        return m;
      }).toList();

      await _saveToStorage(updated);
      emit(state.copyWith(notifications: updated, unreadCount: 0));
    } else {
      // not persisted: only set UI count to 0
      emit(state.copyWith(unreadCount: 0));
      // DO NOT write to prefs
    }
  }
}
