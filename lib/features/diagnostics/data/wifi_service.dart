import '../domain/models/connection_info.dart';
import '../../scanning/domain/models/scan_result.dart';

/// Abstract Wi-Fi service. All platform branching lives here — never in UI code.
abstract class WifiService {
  /// Always available on both platforms (with location permission).
  Future<ConnectionInfo?> getCurrentConnectionInfo();

  /// Android: real RSSI of current network.
  /// iOS: same, but limited to current network only.
  Future<int?> getCurrentRssi();

  /// Android only: returns full list of nearby networks.
  /// iOS: always throws [UnsupportedError].
  Future<List<ScanResult>> scanNetworks();

  /// Whether scanning neighbor networks is supported on this device/platform.
  bool get isScanningSupported;
}
