import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'modules/auth/cubit/auth_cubit.dart';
import 'modules/auth/repository/auth_repository.dart';
import 'modules/itr_request/cubit/itr_request_cubit.dart';
import 'modules/itr_request/repository/itr_request_repository.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const FinEaseApp());
}

class FinEaseApp extends StatelessWidget {
  const FinEaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(create: (_) => AuthCubit(AuthRepository())),
        BlocProvider<ItrRequestCubit>(create: (_) => ItrRequestCubit(ItrRequestRepository())..load()),
      ],
      child: Builder(builder: (context) {
        final router = createRouter(context);
        return ScreenUtilInit(
          designSize: const Size(390, 844),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return MaterialApp.router(
              title: 'FinEase',
              theme: AppTheme.light(),
              darkTheme: AppTheme.dark(),
              routerConfig: router,
            );
          },
        );
      }),
    );
  }
}

