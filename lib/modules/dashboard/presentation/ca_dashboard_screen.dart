import 'package:flutter/material.dart';

class CaDashboardScreen extends StatelessWidget {
  const CaDashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 6,
      itemBuilder: (context, i) => Card(
        child: ListTile(
          title: Text('Assigned ITR #${i + 1}'),
          subtitle: const Text('User: John Doe'),
          trailing: const Icon(Icons.chevron_right),
        ),
      ),
    );
  }
}
