import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../presentation/user_main_navbar.dart';
import '../presentation/ca_main_navbar.dart';
import 'routes.dart';

// Screens imports will be added below; keep placeholders to avoid circular deps
import '../../modules/auth/presentation/login_screen.dart';
import '../../modules/auth/cubit/auth_state.dart';
import '../../modules/dashboard/presentation/user_home_screen.dart';
import '../../modules/itr_request/presentation/itr_request_form_screen.dart';
import '../../modules/itr_request/presentation/itr_request_detail_screen.dart';
import '../../modules/chat/presentation/chat_screen.dart';
import '../../modules/profile/presentation/user_profile_screen.dart';
import '../../modules/dashboard/presentation/ca_dashboard_screen.dart';
import '../../modules/chat/presentation/ca_chat_screen.dart';
import '../../modules/profile/presentation/ca_profile_screen.dart';
import '../../modules/notifications/presentation/notifications_screen.dart';
import '../../modules/auth/cubit/auth_cubit.dart';
import 'refresh_listenable.dart';

GoRouter createRouter(BuildContext context) {
  return GoRouter(
    initialLocation: Routes.login,
    refreshListenable: StreamListenable(context.read<AuthCubit>().stream),
    routes: [
      GoRoute(
        path: Routes.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: Routes.userHome,
        name: 'user_home',
        builder: (context, state) {
          return UserMainNavbar(
            tabs: [
              const UserHomeScreen(),
              const ItrRequestFormScreen(),
              const ChatScreen(),
              const UserProfileScreen(),
            ],
          );
        },
        routes: [
          GoRoute(
            path: 'itr/detail',
            name: 'itr_detail',
            builder: (context, state) => const ItrRequestDetailScreen(),
          ),
        ],
      ),
      GoRoute(
        path: Routes.caDashboard,
        name: 'ca_dashboard',
        builder: (context, state) => CaMainNavbar(
          tabs: const [
            CaDashboardScreen(),
            CaChatScreen(),
            CaProfileScreen(),
          ],
        ),
        routes: [
          GoRoute(
            path: 'request/detail',
            name: 'ca_request_detail',
            builder: (context, state) => const ItrRequestDetailScreen(),
          ),
        ],
      ),
      GoRoute(
        path: Routes.notifications,
        name: 'notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
    ],
    redirect: (context, state) {
      final authState = context.read<AuthCubit>().state;
      final loggingIn = state.matchedLocation == Routes.login;
      if (authState is AuthenticatedState && loggingIn) {
        return authState.role == UserRole.ca ? Routes.caDashboard : Routes.userHome;
      }
      if (authState is UnauthenticatedState && !loggingIn) {
        return Routes.login;
      }
      return null;
    },
  );
}
