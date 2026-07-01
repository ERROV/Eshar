import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/room_measurement.dart';

/// Mapping state holds all room measurements.
class MappingState {
  final List<RoomMeasurement> rooms;
  final String? activeRoomId;
  final String? error;

  const MappingState({
    this.rooms = const [],
    this.activeRoomId,
    this.error,
  });

  MappingState copyWith({
    List<RoomMeasurement>? rooms,
    String? activeRoomId,
    String? error,
  }) =>
      MappingState(
        rooms: rooms ?? this.rooms,
        activeRoomId: activeRoomId,
        error: error,
      );

  RoomMeasurement? get activeRoom =>
      rooms.where((r) => r.roomId == activeRoomId).firstOrNull;
}

class MappingNotifier extends StateNotifier<MappingState> {
  MappingNotifier() : super(const MappingState());

  static const _uuid = Uuid();

  void addRoom(String name) {
    final room = RoomMeasurement(
      roomId: _uuid.v4(),
      roomName: name,
    );
    state = state.copyWith(
      rooms: [...state.rooms, room],
      activeRoomId: room.roomId,
    );
  }

  void setActiveRoom(String roomId) {
    state = state.copyWith(activeRoomId: roomId);
  }

  void addMeasurement(int rssi, {String? note}) {
    final room = state.activeRoom;
    if (room == null) return;

    final point = MeasurementPoint(rssi: rssi, note: note);
    room.measurements.add(point);

    state = state.copyWith(rooms: [...state.rooms]);
  }

  void removeRoom(String roomId) {
    state = state.copyWith(
      rooms: state.rooms.where((r) => r.roomId != roomId).toList(),
      activeRoomId:
          state.activeRoomId == roomId ? null : state.activeRoomId,
    );
  }

  void renameRoom(String roomId, String newName) {
    final room = state.rooms.firstWhere((r) => r.roomId == roomId);
    room.roomName = newName;
    state = state.copyWith(rooms: [...state.rooms]);
  }
}

final mappingProvider =
    StateNotifierProvider<MappingNotifier, MappingState>((ref) {
  return MappingNotifier();
});
