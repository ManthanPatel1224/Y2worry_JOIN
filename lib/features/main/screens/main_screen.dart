import 'package:flutter/material.dart';

import '../../../widgets/navigation/bottom_nav_bar_widget.dart';
import '../../appointment/screens/apppintment_screen.dart';
import '../../earning/screens/earning_screen.dart';
import '../../home/screens/home_screen.dart';
import '../../message/screens/message_screen.dart';
import '../../profile/screens/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    HomeScreen(),

    AppointmentScreen(),

    EarningsScreen(),

    MessageScreen(),

    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: pages),

      bottomNavigationBar: BottomNavigationBarWidget(
        currentIndex: currentIndex,

        unreadCount: 3,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
