import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailCtrl = TextEditingController();
  final pwdCtrl = TextEditingController();
  UserRole selectedRole = UserRole.user;
  bool isSignUp = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FinEase Login')),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthenticatedState) {
            // Navigation is handled by GoRouter redirect
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthenticatingState;
          return Padding(
            padding: EdgeInsets.all(16.w),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 480.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Welcome to FinEase', style: AppTextStyles.h1),
                    SizedBox(height: 6.h),
                    Text(isSignUp ? 'Create your account' : 'Select role and login to continue', style: AppTextStyles.subtitle),
                    SizedBox(height: 20.h),
                    SegmentedButton<UserRole>(
                      segments: const [
                        ButtonSegment(value: UserRole.user, label: Text('User')), 
                        ButtonSegment(value: UserRole.ca, label: Text('CA'))],
                      selected: {selectedRole},
                      onSelectionChanged: (s) {
                        final role = s.first;
                        setState(() => selectedRole = role);
                        context.read<AuthCubit>().setRole(role);
                      },
                    ),
                    SizedBox(height: 16.h),
                    AppTextField(controller: emailCtrl, label: 'Email'),
                    SizedBox(height: 12.h),
                    AppTextField(controller: pwdCtrl, label: 'Password', obscureText: true),
                    SizedBox(height: 20.h),
                    AppButton(
                      text: isLoading
                          ? (isSignUp ? 'Creating account...' : 'Signing in...')
                          : (isSignUp ? 'Sign up' : 'Sign in'),
                      onPressed: isLoading
                          ? null
                          : () async {
                              final email = emailCtrl.text.trim();
                              final pwd = pwdCtrl.text;
                              if (email.isEmpty || pwd.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Please enter email and password')),
                                );
                                return;
                              }
                              try {
                                if (isSignUp) {
                                  await context.read<AuthCubit>().signUpWithEmail(email, pwd);
                                } else {
                                  await context.read<AuthCubit>().signInWithEmail(email, pwd);
                                }
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(e.toString())),
                                );
                              }
                            },
                    ),
                    SizedBox(height: 12.h),
                    SizedBox(
                      height: 48.h,
                      child: OutlinedButton.icon(
                        onPressed: isLoading
                            ? null
                            : () async {
                                try {
                                  await context.read<AuthCubit>().signInWithGoogle();
                                } catch (e) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(e.toString())),
                                  );
                                }
                              },
                        icon: Icon(Icons.g_mobiledata, size: 24.sp),
                        label: Text(isLoading ? 'Please wait...' : 'Continue with Google'),
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                        ),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    TextButton(
                      onPressed: isLoading
                          ? null
                          : () => setState(() => isSignUp = !isSignUp),
                      child: Text(isSignUp
                          ? 'Already have an account? Sign in'
                          : "Don't have an account? Sign up"),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
