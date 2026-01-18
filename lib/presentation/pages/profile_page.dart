import 'package:flutter/material.dart';
import '../widgets/base_widget.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseWidget(
      title: 'Profile Page',
      child: const Center(
        child: Text(
          'Profile Page Content',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}