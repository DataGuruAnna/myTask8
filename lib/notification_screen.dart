import 'package:flutter/material.dart';
import 'package:task8/custom_drawer.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  final List<Map<String, String>> notifications = const [
    {
      'title': 'Order Confirmed',
      'body': 'Your order #12345 has been confirmed.',
      'time': '10 mins ago'
    },
    {
      'title': 'Payment Received',
      'body': 'Your payment of \$149.99 was successful.',
      'time': '1 hour ago'
    },
    {
      'title': 'Special Offer',
      'body': 'Flat 20% off on new arrivals!',
      'time': 'Yesterday'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
         drawer: const CustomDrawer(),
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: notifications.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return ListTile(
            leading: const Icon(Icons.notifications_active, color: Colors.deepPurple),
            title: Text(notification['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(notification['body']!),
            trailing: Text(notification['time']!, style: const TextStyle(color: Colors.grey)),
          );
        },
      ),
    );
  }
}
