import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Signal quality label derived from RSSI value.
enum SignalQuality {
  excellent,
  good,
  fair,
  weak,
  dead;

  /// Human-readable label.
  String get label => switch (this) {
        SignalQuality.excellent => 'Excellent',
        SignalQuality.good => 'Good',
        SignalQuality.fair => 'Fair',
        SignalQuality.weak => 'Weak',
        SignalQuality.dead => 'No Signal',
      };

  /// Semantic color for display.
  Color get color => switch (this) {
        SignalQuality.excellent => AppColors.signalExcellent,
        SignalQuality.good => AppColors.signalGood,
        SignalQuality.fair => AppColors.signalFair,
        SignalQuality.weak => AppColors.signalWeak,
        SignalQuality.dead => AppColors.signalDead,
      };

  /// Number of filled bars (0–4).
  int get bars => switch (this) {
        SignalQuality.excellent => 4,
        SignalQuality.good => 3,
        SignalQuality.fair => 2,
        SignalQuality.weak => 1,
        SignalQuality.dead => 0,
      };
}

class SignalUtils {
  SignalUtils._();

  /// Classify RSSI (dBm) into a [SignalQuality] bucket.
  static SignalQuality fromRssi(int rssi) {
    if (rssi >= -50) return SignalQuality.excellent;
    if (rssi >= -60) return SignalQuality.good;
    if (rssi >= -70) return SignalQuality.fair;
    if (rssi >= -80) return SignalQuality.weak;
    return SignalQuality.dead;
  }

  /// Convert RSSI to approximate percentage (0–100).
  static int rssiToPercent(int rssi) {
    if (rssi >= -50) return 100;
    if (rssi <= -90) return 0;
    // Linear interpolation between -90 (0%) and -50 (100%)
    return ((rssi + 90) * (100 / 40)).round().clamp(0, 100);
  }

  /// Build a list of 4 signal bar widgets.
  static List<Widget> buildBars(int rssi, {double barWidth = 5, double spacing = 2}) {
    final quality = fromRssi(rssi);
    final filledBars = quality.bars;
    final color = quality.color;

    return List.generate(4, (index) {
      final height = 8.0 + (index * 4);
      final filled = index < filledBars;
      return Container(
        width: barWidth,
        height: height,
        margin: EdgeInsets.symmetric(horizontal: spacing / 2),
        decoration: BoxDecoration(
          color: filled ? color : AppColors.divider,
          borderRadius: BorderRadius.circular(2),
        ),
      );
    });
  }
}
