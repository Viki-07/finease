import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/routes.dart';
import '../../auth/cubit/auth_cubit.dart';
import '../../../core/widgets/app_button.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16.w),
      children: [
        const ListTile(title: Text('Name'), subtitle: Text('John Doe')),
        const ListTile(title: Text('Email'), subtitle: Text('john@example.com')),
        SizedBox(height: 24.h),
        AppButton(
          text: 'Sign out',
          onPressed: () {
            context.read<AuthCubit>().logout();
            context.go(Routes.login);
          },
        ),
      ],
    );
  }
}
