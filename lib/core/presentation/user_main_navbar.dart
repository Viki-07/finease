import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../constants/app_colors.dart';

class UserMainNavbarCubit extends Cubit<int> {
  UserMainNavbarCubit() : super(0);
  void setIndex(int i) => emit(i);
}

class UserMainNavbar extends StatelessWidget {
  final List<Widget> tabs;
  const UserMainNavbar({super.key, required this.tabs});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => UserMainNavbarCubit(),
      child: BlocBuilder<UserMainNavbarCubit, int>(
        builder: (context, index) {
          return Scaffold(
            body: SafeArea(child: IndexedStack(index: index, children: tabs)),
            bottomNavigationBar: NavigationBar(
              selectedIndex: index,
              onDestinationSelected: (i) => context.read<UserMainNavbarCubit>().setIndex(i),
              backgroundColor: Colors.white,
              indicatorColor: AppColors.chipBg,
              destinations: const [
                NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
                NavigationDestination(icon: Icon(Icons.upload_file_outlined), selectedIcon: Icon(Icons.upload_file), label: 'File ITR'),
                NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat_bubble), label: 'Chat'),
                NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
              ],
            ),
          );
        },
      ),
    );
  }
}
