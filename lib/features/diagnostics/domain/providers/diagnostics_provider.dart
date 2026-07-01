import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/wifi_service.dart';
import '../../data/android_wifi_service.dart';
import '../../data/ios_wifi_service.dart';
import '../models/connection_info.dart';
import '../../../scanning/domain/models/scan_result.dart';

/// Platform-aware WiFi service provider.
/// Returns Android or iOS implementation based on runtime platform.
final wifiServiceProvider = Provider<WifiService>((ref) {
  if (Platform.isIOS) {
    return IosWifiService();
  }
  return AndroidWifiService();
});

/// Async state for current connection info.
final connectionInfoProvider =
    FutureProvider<ConnectionInfo?>((ref) async {
  final service = ref.watch(wifiServiceProvider);
  return service.getCurrentConnectionInfo();
});

/// Async state for RSSI of current network.
final currentRssiProvider = FutureProvider<int?>((ref) async {
  final service = ref.watch(wifiServiceProvider);
  return service.getCurrentRssi();
});

/// Whether scanning is supported on this device.
final isScanningSupportedProvider = Provider<bool>((ref) {
  final service = ref.watch(wifiServiceProvider);
  return service.isScanningSupported;
});

/// Manual refresh trigger for connection info.
final refreshConnectionProvider = Provider<Future<void> Function(WidgetRef)>((ref) {
  return (widgetRef) async {
    widgetRef.invalidate(connectionInfoProvider);
    widgetRef.invalidate(currentRssiProvider);
  };
});
