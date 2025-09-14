import 'package:flutter/material.dart';

/// Main home screen displayed after successful login and device verification
///
/// Shows a welcome message to the authenticated user.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: const Center(
        child: Text('Welcome! You are logged in.'),
      ),
    );
  }
}