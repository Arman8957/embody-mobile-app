import 'package:flutter/material.dart';

class HomeNotificationPage extends StatelessWidget {
  const HomeNotificationPage({super.key});

  final List<_NotificationItem> notifications = const [
    _NotificationItem(
      message: "Alex liked your post.",
      time: "1 hour ago",
      color: Colors.lightBlue,
    ),
    _NotificationItem(
      message: "New workout suggestion available!",
      time: "1 hour ago",
      color: Colors.green,
    ),
    _NotificationItem(
      message: "Sarah started following you.",
      time: "15 days ago",
      color: Colors.lightBlue,
    ),
    _NotificationItem(
      message: "You’ve reached your goal!",
      time: "15 days ago",
      color: Colors.blueGrey,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          'Notification',
          style: TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w700, // Changed to medium
            fontSize: 16,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          )
        ],
      ),
      body: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = notifications[index];
          return ListTile(
            title: Text(
              item.message,
              style: TextStyle(
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w500, // medium
                fontSize: 14,
                color: item.color,
              ),
            ),
            trailing: Text(
              item.time,
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w500, // medium
                fontSize: 11,
                color: Colors.black54,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _NotificationItem {
  final String message;
  final String time;
  final Color color;

  const _NotificationItem({
    required this.message,
    required this.time,
    required this.color,
  });
}
