import 'package:flutter/material.dart';
import '../dashboard/dashboard_screen.dart';
import '../menu/menu_list_screen.dart';
import '../orders/orders_screen.dart';
import '../messages/conversations_screen.dart';
import '../profile/my_profile_screen.dart';
import '../../widgets/navigation/bottom_nav_bar.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    // Home/Dashboard Screen
    DashboardScreen(),
    // Menu Management Screen
    MenuListScreen(),
    // Orders Management Screen
    OrdersScreen(),
    // Chat/Messages Screen
    ConversationsScreen(),
    // More/Profile Screen
    MyProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
      ),
    );
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }
}