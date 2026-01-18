import 'package:flutter/material.dart';
import '../../domain/services/navigation_service.dart';
import '../routes/app_routes.dart';

class BaseWidget extends StatelessWidget {
  final Widget child;
  final String title;

  const BaseWidget({
    super.key,
    required this.child,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                'Catering Service Admin',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () {
                NavigationService.navigateToAndClear(AppRoutes.HOME);
              },
            ),
            ListTile(
              leading: const Icon(Icons.details),
              title: const Text('Detail'),
              onTap: () {
                NavigationService.navigateTo(AppRoutes.DETAIL);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () {
                NavigationService.navigateTo(AppRoutes.PROFILE);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                NavigationService.navigateTo(AppRoutes.SETTINGS);
              },
            ),
          ],
        ),
      ),
      body: child,
    );
  }
}