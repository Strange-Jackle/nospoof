import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'services/auth_service.dart';
import 'services/device_service.dart';
import 'services/user_service.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/block_screen.dart';

/// Entry point of the application
///
/// Initializes Firebase and runs the main app widget.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

/// Root widget of the application
///
/// Configures the material app with theme and home widget.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NoSpoof App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const AuthWrapper(),
    );
  }
}

/// Authentication wrapper widget
///
/// Listens to auth state changes and routes to appropriate screens
/// based on login status and device access checks.
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasData) {
          return FutureBuilder<bool>(
            future: _checkAccess(snapshot.data!),
            builder: (context, accessSnapshot) {
              if (accessSnapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (accessSnapshot.data ?? false) {
                return const HomeScreen();
              } else {
                return const BlockScreen();
              }
            },
          );
        } else {
          return const LoginScreen();
        }
      },
    );
  }

  /// Checks user access by verifying device match
  ///
  /// Stores user data if necessary and performs device enforcement check.
  Future<bool> _checkAccess(User user) async {
    final deviceService = DeviceService();
    final deviceId = await deviceService.getDeviceId();
    final userService = UserService();
    await userService.storeUserData(user, deviceId);
    return await userService.checkDeviceMatch(user, deviceId);
  }
}
