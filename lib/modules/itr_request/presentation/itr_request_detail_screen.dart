import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/widgets/status_chip.dart';

class ItrRequestDetailScreen extends StatelessWidget {
  const ItrRequestDetailScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16.w),
      children: const [
        ListTile(title: Text('Request ID'), subtitle: Text('#12345')),
        SizedBox(height: 8),
        StatusChip(label: 'In Progress', color: Colors.orange),
        SizedBox(height: 16),
        ListTile(title: Text('Assigned CA'), subtitle: Text('CA Ramesh')),
        SizedBox(height: 16),
        ListTile(title: Text('Uploaded Docs'), subtitle: Text('Form-16.pdf, InvestmentProofs.zip')),
      ],
    );
  }
}
