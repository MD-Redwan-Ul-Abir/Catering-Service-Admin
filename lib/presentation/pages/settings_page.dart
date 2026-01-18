import 'package:flutter/material.dart';
import '../widgets/base_widget.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseWidget(
      title: 'Settings Page',
      child: const Center(
        child: Text(
          'Settings Page Content',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}