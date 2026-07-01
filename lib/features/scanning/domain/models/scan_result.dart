import '../../../diagnostics/domain/models/wifi_network.dart';

/// Wrapper around a single scan result from a Wi-Fi scan operation.
/// Re-uses [WifiNetwork] model but adds metadata about the scan session.
class ScanResult {
  final WifiNetwork network;
  final int scanSessionId;

  ScanResult({
    required this.network,
    required this.scanSessionId,
  });

  String get ssid => network.ssid;
  String get bssid => network.bssid;
  int get rssi => network.rssi;
  int get frequencyMhz => network.frequencyMhz;
  int get channel => network.channel;

  Map<String, dynamic> toJson() => {
        'network': network.toJson(),
        'scanSessionId': scanSessionId,
      };

  factory ScanResult.fromJson(Map<String, dynamic> json) => ScanResult(
        network: WifiNetwork.fromJson(json['network'] as Map<String, dynamic>),
        scanSessionId: json['scanSessionId'] as int,
      );
}
