import 'package:hive/hive.dart';
import '../../../core/utils/channel_utils.dart';
import '../../../core/utils/signal_utils.dart';

part 'wifi_network.g.dart';

@HiveType(typeId: 0)
class WifiNetwork extends HiveObject {
  @HiveField(0)
  final String ssid;

  @HiveField(1)
  final String bssid;

  @HiveField(2)
  final int rssi;

  @HiveField(3)
  final int frequencyMhz;

  @HiveField(4)
  final String capabilities; // Raw WPA/WPA2/WPA3 string

  @HiveField(5)
  final DateTime scannedAt;

  WifiNetwork({
    required this.ssid,
    required this.bssid,
    required this.rssi,
    required this.frequencyMhz,
    required this.capabilities,
    DateTime? scannedAt,
  }) : scannedAt = scannedAt ?? DateTime.now();

  /// Display name — falls back to "Hidden Network" for empty SSID.
  String get displayName => ssid.isEmpty ? 'Hidden Network' : ssid;

  /// Signal quality bucket.
  SignalQuality get signalQuality => SignalUtils.fromRssi(rssi);

  /// Channel number derived from frequency.
  int get channel => ChannelUtils.frequencyToChannel(frequencyMhz);

  /// Band (2.4 / 5 / 6 GHz).
  WifiBand get band => ChannelUtils.frequencyToBand(frequencyMhz);

  /// Approximate signal percentage.
  int get signalPercent => SignalUtils.rssiToPercent(rssi);

  /// Security type parsed from capabilities string.
  String get securityType {
    final caps = capabilities.toUpperCase();
    if (caps.contains('WPA3')) return 'WPA3';
    if (caps.contains('WPA2')) return 'WPA2';
    if (caps.contains('WPA')) return 'WPA';
    if (caps.contains('WEP')) return 'WEP';
    if (caps.contains('ESS') && !caps.contains('WEP')) return 'Open';
    return 'Unknown';
  }

  bool get isOpen => securityType == 'Open';

  Map<String, dynamic> toJson() => {
        'ssid': ssid,
        'bssid': bssid,
        'rssi': rssi,
        'frequencyMhz': frequencyMhz,
        'capabilities': capabilities,
        'scannedAt': scannedAt.toIso8601String(),
      };

  factory WifiNetwork.fromJson(Map<String, dynamic> json) => WifiNetwork(
        ssid: json['ssid'] as String,
        bssid: json['bssid'] as String,
        rssi: json['rssi'] as int,
        frequencyMhz: json['frequencyMhz'] as int,
        capabilities: json['capabilities'] as String,
        scannedAt: DateTime.parse(json['scannedAt'] as String),
      );

  @override
  String toString() =>
      'WifiNetwork($displayName, ch:$channel, ${rssi}dBm, $securityType)';
}
