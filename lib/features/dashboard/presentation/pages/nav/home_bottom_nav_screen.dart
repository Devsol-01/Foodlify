// In your scaffold page
import 'package:flutter/material.dart';

import '../dashboard/dashboard.dart';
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
    SearchPage(),
    AIAssistantPage(),
    OrdersPage(),
    ProfilePage(),
  ];

  final items = const [
    NavSpec('Home', 'assets/icons/home.svg'),
    NavSpec('Search', 'assets/icons/search.svg'),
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






class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Search Page')),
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

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Orders Page')),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Profile Page')),
    );
  }
}