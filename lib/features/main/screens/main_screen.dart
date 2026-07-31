import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/navigation/navigation_provider.dart';
import '../../../core/network/connectivity/connectivity_listener.dart';

import '../../../widgets/navigation/bottom_nav_bar_widget.dart';

import '../../appointment/screens/apppintment_screen.dart';
import '../../earning/screens/earning_screen.dart';
import '../../home/presentation/providers/home_provider.dart';
import '../../home/presentation/screens/home_screen.dart';
import '../../message/screens/message_screen.dart';
import '../../profile/screens/profile_screen.dart';

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navigationIndexProvider);

    const pages = [
      HomeScreen(),
      AppointmentScreen(),
      EarningsScreen(),
      MessageScreen(),
      ProfileScreen(),
    ];

    Future<void> refreshCurrentScreen() async {
      switch (currentIndex) {
        case 0:
          await ref.read(homeProvider.notifier).refresh();
          break;

        // TODO: Add remaining providers when implemented.
        //
        // case 1:
        //   await ref.read(appointmentProvider.notifier).refresh();
        //   break;
        //
        // case 2:
        //   await ref.read(earningProvider.notifier).refresh();
        //   break;
        //
        // case 3:
        //   await ref.read(messageProvider.notifier).refresh();
        //   break;
        //
        // case 4:
        //   await ref.read(profileProvider.notifier).refresh();
        //   break;
      }
    }

    return Scaffold(
      body: ConnectivityListener(
        onReconnect: refreshCurrentScreen,
        child: IndexedStack(index: currentIndex, children: pages),
      ),
      bottomNavigationBar: BottomNavigationBarWidget(
        currentIndex: currentIndex,
        unreadCount: 3,
        onTap: (index) {
          ref.read(navigationIndexProvider.notifier).state = index;
        },
      ),
    );
  }
}
