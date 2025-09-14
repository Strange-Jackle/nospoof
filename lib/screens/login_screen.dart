import 'package:flutter/material.dart';
import '../services/auth_service.dart';

/// Login screen for user authentication
///
/// Displays a simple interface with Google Sign-In button.
/// Upon successful sign-in, navigation is handled by auth wrapper.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            final authService = AuthService();
            await authService.signInWithGoogle();
            // The stream builder in main will handle navigation
          },
          child: const Text('Sign in with Google'),
        ),
      ),
    );
  }
}