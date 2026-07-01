import 'package:network_info_plus/network_info_plus.dart';
import '../domain/models/connection_info.dart';
import '../../scanning/domain/models/scan_result.dart';
import 'wifi_service.dart';

/// iOS implementation — limited to current connection info only.
/// Neighbor scanning is NOT available on iOS.
class IosWifiService implements WifiService {
  final _networkInfo = NetworkInfo();

  @override
  bool get isScanningSupported => false;

  @override
  Future<ConnectionInfo?> getCurrentConnectionInfo() async {
    try {
      final results = await Future.wait([
        _networkInfo.getWifiName(),
        _networkInfo.getWifiBSSID(),
        _networkInfo.getWifiIP(),
      ]);

      final ssid = _cleanSsid(results[0] as String?);
      final bssid = results[1] as String? ?? '';
      final ip = results[2] as String? ?? '';

      // iOS does not expose RSSI of current network via public APIs.
      // We use a placeholder — the UI should handle this gracefully.
      // Some approaches use signalStrength from NEHotspotNetwork (iOS 14+)
      // but that requires the Access WiFi Information entitlement.
      final rssi = -65; // Approximate — iOS limitation

      return ConnectionInfo(
        ssid: ssid,
        bssid: bssid,
        rssi: rssi,
        frequencyMhz: 0, // Not available on iOS
        ipAddress: ip,
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Future<int?> getCurrentRssi() async {
    // iOS: not available through public APIs
    // Return null so UI can show "N/A"
    return null;
  }

  @override
  Future<List<ScanResult>> scanNetworks() {
    throw UnsupportedError(
      'Wi-Fi scanning of neighbor networks is not available on iOS. '
      'Apple blocks third-party apps from scanning surrounding networks.',
    );
  }

  String _cleanSsid(String? raw) {
    if (raw == null) return '';
    return raw.trim();
  }
}
