import '../../../core/utils/signal_utils.dart';
import '../../../core/utils/channel_utils.dart';

/// Represents the current Wi-Fi connection info.
class ConnectionInfo {
  final String ssid;
  final String bssid;
  final int rssi;
  final int frequencyMhz;
  final String ipAddress;
  final int? linkSpeedMbps;
  final String? wifiStandard; // e.g. "Wi-Fi 6", "Wi-Fi 5"
  final DateTime measuredAt;

  ConnectionInfo({
    required this.ssid,
    required this.bssid,
    required this.rssi,
    required this.frequencyMhz,
    required this.ipAddress,
    this.linkSpeedMbps,
    this.wifiStandard,
    DateTime? measuredAt,
  }) : measuredAt = measuredAt ?? DateTime.now();

  String get displayName => ssid.isEmpty ? 'Unknown Network' : ssid;

  SignalQuality get signalQuality => SignalUtils.fromRssi(rssi);

  int get signalPercent => SignalUtils.rssiToPercent(rssi);

  int get channel => ChannelUtils.frequencyToChannel(frequencyMhz);

  WifiBand get band => ChannelUtils.frequencyToBand(frequencyMhz);

  Map<String, dynamic> toJson() => {
        'ssid': ssid,
        'bssid': bssid,
        'rssi': rssi,
        'frequencyMhz': frequencyMhz,
        'ipAddress': ipAddress,
        'linkSpeedMbps': linkSpeedMbps,
        'wifiStandard': wifiStandard,
        'measuredAt': measuredAt.toIso8601String(),
      };

  factory ConnectionInfo.fromJson(Map<String, dynamic> json) => ConnectionInfo(
        ssid: json['ssid'] as String,
        bssid: json['bssid'] as String,
        rssi: json['rssi'] as int,
        frequencyMhz: json['frequencyMhz'] as int,
        ipAddress: json['ipAddress'] as String,
        linkSpeedMbps: json['linkSpeedMbps'] as int?,
        wifiStandard: json['wifiStandard'] as String?,
        measuredAt: DateTime.parse(json['measuredAt'] as String),
      );

  ConnectionInfo copyWith({
    String? ssid,
    String? bssid,
    int? rssi,
    int? frequencyMhz,
    String? ipAddress,
    int? linkSpeedMbps,
    String? wifiStandard,
    DateTime? measuredAt,
  }) =>
      ConnectionInfo(
        ssid: ssid ?? this.ssid,
        bssid: bssid ?? this.bssid,
        rssi: rssi ?? this.rssi,
        frequencyMhz: frequencyMhz ?? this.frequencyMhz,
        ipAddress: ipAddress ?? this.ipAddress,
        linkSpeedMbps: linkSpeedMbps ?? this.linkSpeedMbps,
        wifiStandard: wifiStandard ?? this.wifiStandard,
        measuredAt: measuredAt ?? this.measuredAt,
      );
}
