import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../constants/app_colors.dart';

class CaMainNavbarCubit extends Cubit<int> {
  CaMainNavbarCubit() : super(0);
  void setIndex(int i) => emit(i);
}

class CaMainNavbar extends StatelessWidget {
  final List<Widget> tabs;
  const CaMainNavbar({super.key, required this.tabs});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CaMainNavbarCubit(),
      child: BlocBuilder<CaMainNavbarCubit, int>(
        builder: (context, index) {
          return Scaffold(
            body: SafeArea(child: IndexedStack(index: index, children: tabs)),
            bottomNavigationBar: NavigationBar(
              selectedIndex: index,
              onDestinationSelected: (i) => context.read<CaMainNavbarCubit>().setIndex(i),
              backgroundColor: Colors.white,
              indicatorColor: AppColors.chipBg,
              destinations: const [
                NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Dashboard'),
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
