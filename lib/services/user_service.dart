import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Service for managing user data in Firestore
///
/// Handles storage of user information, device enforcement checks,
/// and reset requests for single-device access control.
class UserService {
  /// Firestore instance for database operations
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Stores initial user data in Firestore on first login
  ///
  /// Creates a user document with email, device ID, and reset flag
  /// if it doesn't already exist.
  Future<void> storeUserData(User user, String deviceId) async {
    final docRef = _firestore.collection('users').doc(user.uid);
    final doc = await docRef.get();

    if (!doc.exists) {
      await docRef.set({
        'userId': user.uid,
        'email': user.email,
        'deviceId': deviceId,
        'resetRequested': false,
      });
    }
  }

  /// Checks if the current device matches the stored device ID
  ///
  /// Returns true if devices match and no reset is requested,
  /// false otherwise. Used for access enforcement.
  Future<bool> checkDeviceMatch(User user, String currentDeviceId) async {
    final docRef = _firestore.collection('users').doc(user.uid);
    final doc = await docRef.get();

    if (doc.exists) {
      final data = doc.data();
      return data?['deviceId'] == currentDeviceId && !(data?['resetRequested'] ?? false);
    }
    return false;
  }

  /// Handles device reset requests
  ///
  /// Updates the reset flag in Firestore and sends a verification email
  /// to the user for confirmation.
  Future<void> requestReset(User user) async {
    final docRef = _firestore.collection('users').doc(user.uid);
    await docRef.update({'resetRequested': true});
    await user.sendEmailVerification();
  }
}