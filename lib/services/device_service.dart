import 'package:shared_preferences/shared_preferences.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';

/// Service for managing device identification
///
/// Handles generation and persistent storage of unique device identifiers
/// using device_info_plus for platform-specific persistent identifiers.
class DeviceService {
  /// Key for storing device ID in shared preferences
  static const String _deviceIdKey = 'device_id';

  /// Retrieves or generates a unique device ID
  ///
  /// Returns cached ID if available, otherwise generates and stores a new one.
  /// Uses device_info_plus for platform-specific persistent IDs.
  Future<String> getDeviceId() async {
    final prefs = await SharedPreferences.getInstance();
    String? storedId = prefs.getString(_deviceIdKey);

    if (storedId != null) {
      return storedId;
    }

    String deviceId = 'unknown';
  try {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (kIsWeb) {
      WebBrowserInfo webInfo = await deviceInfo.webBrowserInfo;
      deviceId = 'web_\${webInfo.userAgent?.hashCode ?? 0}';
    } else if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      deviceId = androidInfo.id;
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      deviceId = iosInfo.identifierForVendor ?? 'ios_unknown';
    }
  } catch (e) {
    debugPrint('Failed to get device info: \$e');
  }

    // Store the deviceId
    await prefs.setString(_deviceIdKey, deviceId);
    return deviceId;
  }
}