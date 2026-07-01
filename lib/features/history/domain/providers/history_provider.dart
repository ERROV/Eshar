import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/history_entry.dart';

const _historyBoxName = 'history_box';

class HistoryNotifier extends StateNotifier<List<HistoryEntry>> {
  final Box<HistoryEntry> _box;

  HistoryNotifier(this._box) : super(_box.values.toList());

  static const _uuid = Uuid();

  Future<void> addEntry({
    required String ssid,
    required int rssi,
    required int frequencyMhz,
    double? downloadSpeedMbps,
    double? uploadSpeedMbps,
    int? latencyMs,
  }) async {
    final entry = HistoryEntry(
      id: _uuid.v4(),
      timestamp: DateTime.now(),
      ssid: ssid,
      rssi: rssi,
      frequencyMhz: frequencyMhz,
      downloadSpeedMbps: downloadSpeedMbps,
      uploadSpeedMbps: uploadSpeedMbps,
      latencyMs: latencyMs,
    );
    await _box.add(entry);
    state = _box.values.toList();
  }

  Future<void> removeEntry(String id) async {
    final key = _box.keys.firstWhere(
      (k) => _box.get(k)?.id == id,
      orElse: () => null,
    );
    if (key != null) {
      await _box.delete(key);
      state = _box.values.toList();
    }
  }

  Future<void> clearAll() async {
    await _box.clear();
    state = [];
  }

  /// Get entries within a time range.
  List<HistoryEntry> entriesInRange(DateTime from, DateTime to) {
    return state
        .where((e) => e.timestamp.isAfter(from) && e.timestamp.isBefore(to))
        .toList();
  }
}

final historyBoxProvider = Provider<Box<HistoryEntry>>((ref) {
  throw UnimplementedError('Must be overridden in main.dart after Hive init');
});

final historyProvider =
    StateNotifierProvider<HistoryNotifier, List<HistoryEntry>>((ref) {
  final box = ref.watch(historyBoxProvider);
  return HistoryNotifier(box);
});
