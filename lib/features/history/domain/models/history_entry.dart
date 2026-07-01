import 'package:hive/hive.dart';

part 'history_entry.g.dart';

@HiveType(typeId: 3)
class HistoryEntry extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime timestamp;

  @HiveField(2)
  final String ssid;

  @HiveField(3)
  final int rssi;

  @HiveField(4)
  final int frequencyMhz;

  @HiveField(5)
  final double? downloadSpeedMbps;

  @HiveField(6)
  final double? uploadSpeedMbps;

  @HiveField(7)
  final int? latencyMs;

  HistoryEntry({
    required this.id,
    required this.timestamp,
    required this.ssid,
    required this.rssi,
    required this.frequencyMhz,
    this.downloadSpeedMbps,
    this.uploadSpeedMbps,
    this.latencyMs,
  });

  bool get hasSpeedData =>
      downloadSpeedMbps != null && uploadSpeedMbps != null;

  Map<String, dynamic> toJson() => {
        'id': id,
        'timestamp': timestamp.toIso8601String(),
        'ssid': ssid,
        'rssi': rssi,
        'frequencyMhz': frequencyMhz,
        'downloadSpeedMbps': downloadSpeedMbps,
        'uploadSpeedMbps': uploadSpeedMbps,
        'latencyMs': latencyMs,
      };
}
