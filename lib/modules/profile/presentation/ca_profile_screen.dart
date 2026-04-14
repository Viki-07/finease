import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CaProfileScreen extends StatelessWidget {
  const CaProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16.w),
      children: const [
        ListTile(title: Text('Name'), subtitle: Text('CA Ramesh')),
        ListTile(title: Text('Email'), subtitle: Text('ca.ramesh@example.com')),
        ListTile(title: Text('Earnings'), subtitle: Text('₹0 (placeholder)')),
      ],
    );
  }
}
