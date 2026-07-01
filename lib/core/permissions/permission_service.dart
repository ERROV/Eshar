import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

class PermissionService {
  /// Request all Wi-Fi related permissions.
  /// Android: needs fine location for Wi-Fi scanning.
  /// iOS: needs location for SSID read only.
  Future<bool> requestWifiPermissions() async {
    if (Platform.isIOS) {
      // iOS only needs location for SSID read
      final status = await Permission.locationWhenInUse.request();
      return status.isGranted;
    }
    // Android: needs fine location for Wi-Fi scanning
    final statuses = await [
      Permission.locationWhenInUse,
    ].request();
    return statuses[Permission.locationWhenInUse]?.isGranted ?? false;
  }

  /// Check if permissions are already granted without requesting.
  Future<bool> get wifiPermissionsGranted async {
    return await Permission.locationWhenInUse.isGranted;
  }

  /// Open app settings if permissions were permanently denied.
  Future<void> openSettings() async {
    await openAppSettings();
  }

  /// Check if permission was permanently denied (user selected "Don't ask again").
  Future<bool> get locationPermanentlyDenied async {
    return await Permission.locationWhenInUse.isPermanentlyDenied;
  }
}
