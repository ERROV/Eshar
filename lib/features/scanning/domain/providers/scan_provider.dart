import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../diagnostics/domain/providers/diagnostics_provider.dart';
import '../models/scan_result.dart';

/// Scan state — loading, results, error.
class ScanState {
  final bool isScanning;
  final List<ScanResult> results;
  final String? error;
  final DateTime? lastScanTime;

  const ScanState({
    this.isScanning = false,
    this.results = const [],
    this.error,
    this.lastScanTime,
  });

  ScanState copyWith({
    bool? isScanning,
    List<ScanResult>? results,
    String? error,
    DateTime? lastScanTime,
  }) =>
      ScanState(
        isScanning: isScanning ?? this.isScanning,
        results: results ?? this.results,
        error: error,
        lastScanTime: lastScanTime ?? this.lastScanTime,
      );
}

class ScanNotifier extends StateNotifier<ScanState> {
  final WifiService _service; // Using WifiService via provider

  ScanNotifier(this._service) : super(const ScanState());

  Future<void> scan() async {
    state = state.copyWith(isScanning: true, error: null);
    try {
      final results = await _service.scanNetworks();
      state = state.copyWith(
        isScanning: false,
        results: results,
        lastScanTime: DateTime.now(),
      );
    } catch (e) {
      state = state.copyWith(
        isScanning: false,
        error: e.toString(),
      );
    }
  }

  void clear() {
    state = const ScanState();
  }
}

final scanProvider =
    StateNotifierProvider<ScanNotifier, ScanState>((ref) {
  final wifiService = ref.watch(wifiServiceProvider);
  return ScanNotifier(wifiService);
});
