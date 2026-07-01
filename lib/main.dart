import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'app.dart';
import 'features/diagnostics/domain/models/wifi_network.dart';
import 'features/mapping/domain/models/room_measurement.dart';
import 'features/history/domain/models/history_entry.dart';
import 'features/history/domain/providers/history_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait for MVP
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize Hive
  await Hive.initFlutter();

  // Register adapters
  Hive.registerAdapter(WifiNetworkAdapter());
  Hive.registerAdapter(RoomMeasurementAdapter());
  Hive.registerAdapter(MeasurementPointAdapter());
  Hive.registerAdapter(HistoryEntryAdapter());

  // Open history box
  final historyBox = await Hive.openBox<HistoryEntry>('history_box');

  runApp(
    ProviderScope(
      overrides: [
        historyBoxProvider.overrideWithValue(historyBox),
      ],
      child: const WiFiScoutApp(),
    ),
  );
}
