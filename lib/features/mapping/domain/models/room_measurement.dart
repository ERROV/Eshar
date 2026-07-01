import 'package:hive/hive.dart';

part 'room_measurement.g.dart';

@HiveType(typeId: 1)
class RoomMeasurement extends HiveObject {
  @HiveField(0)
  final String roomId;

  @HiveField(1)
  String roomName;

  @HiveField(2)
  final List<MeasurementPoint> measurements;

  @HiveField(3)
  DateTime createdAt;

  RoomMeasurement({
    required this.roomId,
    required this.roomName,
    List<MeasurementPoint>? measurements,
    DateTime? createdAt,
  })  : measurements = measurements ?? [],
        createdAt = createdAt ?? DateTime.now();

  double get averageRssi {
    if (measurements.isEmpty) return 0;
    return measurements.map((m) => m.rssi).reduce((a, b) => a + b) /
        measurements.length;
  }

  int? get bestRssi =>
      measurements.isEmpty ? null : measurements.map((m) => m.rssi).reduce((a, b) => a > b ? a : b);

  int? get worstRssi =>
      measurements.isEmpty ? null : measurements.map((m) => m.rssi).reduce((a, b) => a < b ? a : b);
}

@HiveType(typeId: 2)
class MeasurementPoint extends HiveObject {
  @HiveField(0)
  final int rssi;

  @HiveField(1)
  final DateTime measuredAt;

  @HiveField(2)
  final String? note;

  MeasurementPoint({
    required this.rssi,
    DateTime? measuredAt,
    this.note,
  }) : measuredAt = measuredAt ?? DateTime.now();
}
