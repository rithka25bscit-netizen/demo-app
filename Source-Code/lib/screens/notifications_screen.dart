import 'package:flutter/material.dart';
import '../state/mealiva_state.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key, required this.state});

  final MealivaState state;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  Widget build(BuildContext context) {
    final unread = widget.state.unreadNotificationCount;

    return Scaffold(
      appBar: AppBar(title: Text('Notifications ($unread)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    widget.state.markAllNotificationsRead();
                    setState(() {});
                  },
                  child: const Text('Mark All Read'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    widget.state.simulateNotification();
                    setState(() {});
                  },
                  child: const Text('+ Simulate Alert'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...widget.state.notifications.map(
            (n) => Card(
              color: n.unread ? const Color(0xFFF0FDF4) : Colors.white,
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Chip(
                      label: Text(
                        n.type,
                        style: const TextStyle(fontSize: 10),
                      ),
                      backgroundColor: const Color(0xFFDCFCE7),
                      visualDensity: VisualDensity.compact,
                    ),
                    Text(
                      n.timeAgo,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        n.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(n.body),
                    ],
                  ),
                ),
                onTap: () {
                  widget.state.markNotificationRead(n.id);
                  setState(() {});
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
