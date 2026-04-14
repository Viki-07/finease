import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_text_styles.dart';

class UserHomeScreen extends StatelessWidget {
  const UserHomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16.w),
      children: [
        Text('Your ITR Requests', style: AppTextStyles.h2),
        SizedBox(height: 12.h),
        ...List.generate(5, (i) => Card(
          child: ListTile(
            title: Text('ITR Request #${i + 1}'),
            subtitle: const Text('Status: In Progress'),
            trailing: const Icon(Icons.chevron_right),
          ),
        )),
      ],
    );
  }
}
