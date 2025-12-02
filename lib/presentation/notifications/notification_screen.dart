import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../bloc/notification/notification_bloc.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<Map<String, dynamic>> notifications = [];

  @override
  void initState() {
    super.initState();
    _loadNotifications();
    // Clear only UI (DO NOT persist)
    context.read<NotificationBloc>().add(MarkAllRead(persist: false));
  }

  Future<void> _loadNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final String? savedJson = prefs.getString('notifications');
    if (savedJson != null) {
      final List<Map<String, dynamic>> savedNotifications =
          List<Map<String, dynamic>>.from(jsonDecode(savedJson));
      setState(() {
        notifications = savedNotifications;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (notifications.isEmpty) {
      return Scaffold(
          appBar: AppBar(title: const Text("Notifications")),
          body: const Center(child: Text("No notifications")));
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final n = notifications[index];
          return ListTile(
            title: Text(n["name"]),
            subtitle: Text("Slot: ${n["slot"]} • ${n["time"]}"),
            trailing: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () async {
                // Remove from SharedPreferences
                final prefs = await SharedPreferences.getInstance();
                notifications.removeAt(index);
                await prefs.setString(
                    'notifications', jsonEncode(notifications));
                setState(() {}); // refresh list

                // Remove from Bloc
                context
                    .read<NotificationBloc>()
                    .add(RemoveNotification(n["id"]));
              },
            ),
          );
        },
      ),
    );
  }
}
