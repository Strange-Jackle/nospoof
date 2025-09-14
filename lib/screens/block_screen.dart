import 'package:flutter/material.dart';
import '../services/user_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Screen displayed when access is denied due to device mismatch
///
/// Shows denial message and button to request device reset.
class BlockScreen extends StatelessWidget {
  const BlockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text('Access Denied')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('This account is already linked to another device.'),
            ElevatedButton(
              onPressed: () async {
                if (user != null) {
                  final userService = UserService();
                  await userService.requestReset(user);
                  // Optionally, show a message
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Reset requested. Please contact support or wait for manual approval.')),
                  );
                }
              },
              child: const Text('Request Device Reset'),
            ),
          ],
        ),
      ),
    );
  }
}