// In your scaffold page
import 'package:flutter/material.dart';

import '../../../../orders/presentation/pages/cart/cart_page.dart';
import '../dashboard/dashboard.dart';
import '../profile/profile_page.dart';
import '../store/store_page.dart';
import 'home_nav_widget.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int index = 0;
  final pages = const [
    Dashboard(),
    StorePage(),
    AIAssistantPage(),
    OrdersPage(),
    ProfilePage(),
  ];

  final items = const [
    NavSpec('Home', 'assets/icons/home.svg'),
    NavSpec('Shopping', 'assets/icons/shop.svg'),
    NavSpec('AI Assistant', 'assets/icons/robot.svg'),
    NavSpec('Orders', 'assets/icons/bag.svg'),
    NavSpec('Profile', 'assets/icons/user.svg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: index, children: pages),
      bottomNavigationBar: AppBottomNav(
        currentIndex: index,
        items: items,
        onChanged: (i) => setState(() => index = i),
        // optional overrides:
        // activeColor: const Color(0xFFFF5A1F),
        // inactiveColor: const Color(0xFFB8B8B8),
        // background: const Color(0xFFF7F7F8),
      ),
    );
  }
}







class AIAssistantPage extends StatelessWidget {
  const AIAssistantPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('AI Assistant Page')),
    );
  }
}



