import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Permission status for the app.
class PermissionState {
  final bool locationGranted;
  final bool wifiPermissionsGranted;
  final bool hasRequestedBefore;

  const PermissionState({
    this.locationGranted = false,
    this.wifiPermissionsGranted = false,
    this.hasRequestedBefore = false,
  });

  bool get allGranted => locationGranted && wifiPermissionsGranted;

  PermissionState copyWith({
    bool? locationGranted,
    bool? wifiPermissionsGranted,
    bool? hasRequestedBefore,
  }) =>
      PermissionState(
        locationGranted: locationGranted ?? this.locationGranted,
        wifiPermissionsGranted:
            wifiPermissionsGranted ?? this.wifiPermissionsGranted,
        hasRequestedBefore: hasRequestedBefore ?? this.hasRequestedBefore,
      );
}

class PermissionNotifier extends StateNotifier<PermissionState> {
  PermissionNotifier() : super(const PermissionState());

  void update({required bool locationGranted, required bool wifiPermissionsGranted}) {
    state = state.copyWith(
      locationGranted: locationGranted,
      wifiPermissionsGranted: wifiPermissionsGranted,
      hasRequestedBefore: true,
    );
  }

  void reset() {
    state = const PermissionState();
  }
}

final permissionProvider =
    StateNotifierProvider<PermissionNotifier, PermissionState>(
  (ref) => PermissionNotifier(),
);
