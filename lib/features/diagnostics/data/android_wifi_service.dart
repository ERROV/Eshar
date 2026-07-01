import 'package:wifi_scan/wifi_scan.dart';
import 'package:network_info_plus/network_info_plus.dart';
import '../domain/models/connection_info.dart';
import '../domain/models/wifi_network.dart';
import '../../scanning/domain/models/scan_result.dart';
import 'wifi_service.dart';

/// Android implementation — full Wi-Fi scanning available.
class AndroidWifiService implements WifiService {
  final _networkInfo = NetworkInfo();
  final _wifiScan = WiFiScan.instance;

  int _sessionId = 0;

  @override
  bool get isScanningSupported => true;

  @override
  Future<ConnectionInfo?> getCurrentConnectionInfo() async {
    try {
      final results = await Future.wait([
        _networkInfo.getWifiName(), // SSID
        _networkInfo.getWifiBSSID(),
        _networkInfo.getWifiIP(),
        _networkInfo.getWifiSubmask(),
      ]);

      final ssid = _cleanSsid(results[0] as String?);
      final bssid = results[1] as String? ?? '';
      final ip = results[2] as String? ?? '';

      // RSSI via wifi_scan package for current connection
      final rssi = await getCurrentRssi() ?? -70;
      final freq = await _getFrequencyFromScan() ?? 2437;

      return ConnectionInfo(
        ssid: ssid,
        bssid: bssid,
        rssi: rssi,
        frequencyMhz: freq,
        ipAddress: ip,
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Future<int?> getCurrentRssi() async {
    try {
      final scanResult = await _wifiScan.getScannedResults();
      if (scanResult.isEmpty) return null;

      // Find the network we're currently connected to
      final currentBssid = await _networkInfo.getWifiBSSID();
      if (currentBssid == null) return null;

      for (final ap in scanResult) {
        if (ap.bssid == currentBssid) {
          return ap.level; // RSSI in dBm
        }
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<ScanResult>> scanNetworks() async {
    _sessionId++;

    // Trigger a fresh scan
    final canScan = await _wifiScan.canStartScan();
    if (canScan == CanStartScan.yes) {
      await _wifiScan.startScan();
    }

    final results = await _wifiScan.getScannedResults();

    return results.map((ap) {
      final network = WifiNetwork(
        ssid: ap.ssid,
        bssid: ap.bssid,
        rssi: ap.level,
        frequencyMhz: ap.frequency,
        capabilities: ap.capabilities,
      );
      return ScanResult(
        network: network,
        scanSessionId: _sessionId,
      );
    }).toList();
  }

  /// Strip surrounding quotes from SSID (common on Android).
  String _cleanSsid(String? raw) {
    if (raw == null) return '';
    var ssid = raw.trim();
    if (ssid.startsWith('"') && ssid.endsWith('"')) {
      ssid = ssid.substring(1, ssid.length - 1);
    }
    return ssid;
  }

  /// Get frequency of current network from scan results.
  Future<int?> _getFrequencyFromScan() async {
    try {
      final bssid = await _networkInfo.getWifiBSSID();
      if (bssid == null) return null;
      final results = await _wifiScan.getScannedResults();
      for (final ap in results) {
        if (ap.bssid == bssid) return ap.frequency;
      }
    } catch (_) {}
    return null;
  }
}
