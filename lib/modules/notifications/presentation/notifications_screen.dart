import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, i) => const ListTile(
        leading: Icon(Icons.notifications_none),
        title: Text('Notification'),
        subtitle: Text('This is a placeholder notification'),
      ),
    );
  }
}
