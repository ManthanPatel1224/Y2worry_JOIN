import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/navigation/navigation_provider.dart';
import '../../../core/network/connectivity/connectivity_listener.dart';
import '../../../widgets/navigation/bottom_nav_bar_widget.dart';
import '../../appointment/presentation/providers/appointment_provider.dart';
import '../../appointment/presentation/screens/apppintment_screen.dart';
import '../../chat/presentation/providers/chat_provider.dart';
import '../../chat/presentation/screens/message_screen.dart';
import '../../earning/screens/earning_screen.dart';
import '../../home/presentation/providers/home_provider.dart';
import '../../home/presentation/screens/home_screen.dart';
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
      try {
        switch (currentIndex) {
          case 0:
            await ref.read(homeProvider.notifier).refresh();
            break;

          case 1:
            await ref.read(appointmentProvider.notifier).refresh();
            break;

          case 2:
            // TODO: Earnings refresh
            break;

          case 3:
            await ref.read(chatProvider.notifier).refresh();
            break;

          case 4:
            // TODO: Profile refresh
            break;
        }
      } catch (e, stack) {
        debugPrint("Refresh Error => $e");
        debugPrint(stack.toString());
      }
    }

    return Scaffold(
      body: ConnectivityListener(
        onReconnect: refreshCurrentScreen,
        child: IndexedStack(index: currentIndex, children: pages),
      ),
      bottomNavigationBar: BottomNavigationBarWidget(
        currentIndex: currentIndex,
        unreadCount: 3, // Later replace with unread provider
        onTap: (index) async {
          if (index == currentIndex) return;

          ref.read(navigationIndexProvider.notifier).state = index;

          try {
            switch (index) {
              case 0:
                await ref.read(homeProvider.notifier).refresh();
                break;

              case 1:
                await ref.read(appointmentProvider.notifier).refresh();
                break;

              case 2:
                // TODO: Earnings refresh
                break;

              case 3:
                await ref.read(chatProvider.notifier).refresh();
                break;

              case 4:
                // TODO: Profile refresh
                break;
            }
          } catch (e, stack) {
            debugPrint("Tab Refresh Error => $e");
            debugPrint(stack.toString());
          }
        },
      ),
    );
  }
}
