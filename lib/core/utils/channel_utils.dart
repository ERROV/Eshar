import '../theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Wi-Fi frequency band.
enum WifiBand {
  band2_4GHz,
  band5GHz,
  band6GHz,
  unknown;

  Color get color => switch (this) {
        WifiBand.band2_4GHz => AppColors.band24,
        WifiBand.band5GHz => AppColors.band5,
        WifiBand.band6GHz => AppColors.band6,
        WifiBand.unknown => AppColors.onSurface2,
      };

  String get label => switch (this) {
        WifiBand.band2_4GHz => '2.4 GHz',
        WifiBand.band5GHz => '5 GHz',
        WifiBand.band6GHz => '6 GHz',
        WifiBand.unknown => 'Unknown',
      };
}

class ChannelUtils {
  ChannelUtils._();

  /// Convert frequency (MHz) to Wi-Fi channel number.
  static int frequencyToChannel(int frequencyMhz) {
    // 2.4 GHz band: channels 1–14
    if (frequencyMhz >= 2412 && frequencyMhz <= 2484) {
      if (frequencyMhz == 2484) return 14;
      return (frequencyMhz - 2407) ~/ 5;
    }
    // 5 GHz band: channels 36–165
    if (frequencyMhz >= 5160 && frequencyMhz <= 5825) {
      return (frequencyMhz - 5000) ~/ 5;
    }
    // 6 GHz band: channels 1–233
    if (frequencyMhz >= 5945 && frequencyMhz <= 7125) {
      return (frequencyMhz - 5950) ~/ 5 + 1;
    }
    return 0;
  }

  /// Determine the Wi-Fi band from frequency (MHz).
  static WifiBand frequencyToBand(int frequencyMhz) {
    if (frequencyMhz >= 2400 && frequencyMhz <= 2500) return WifiBand.band2_4GHz;
    if (frequencyMhz >= 5000 && frequencyMhz <= 5900) return WifiBand.band5GHz;
    if (frequencyMhz >= 5925 && frequencyMhz <= 7125) return WifiBand.band6GHz;
    return WifiBand.unknown;
  }

  /// Non-overlapping channels for 2.4 GHz (recommended).
  static const List<int> nonOverlapping24 = [1, 6, 11];

  /// Whether a channel is non-overlapping in 2.4 GHz.
  static bool isNonOverlapping(int channel) => nonOverlapping24.contains(channel);

  /// Suggest the best channel given a map of channel → count of networks.
  /// For 2.4 GHz, prefers non-overlapping channels 1, 6, 11.
  static int? bestChannel24(Map<int, int> channelUsage) {
    int? best;
    int minCount = 999;
    for (final ch in nonOverlapping24) {
      final count = channelUsage[ch] ?? 0;
      if (count < minCount) {
        minCount = count;
        best = ch;
      }
    }
    return best;
  }

  /// Suggest the best 5 GHz channel (DFS channels preferred for less congestion).
  static int? bestChannel5(Map<int, int> channelUsage) {
    // DFS channels: 52–144 (less crowded typically)
    final dfsChannels = [36, 40, 44, 48, 52, 56, 60, 64, 100, 104, 108, 112, 116, 120, 124, 128, 132, 136, 140, 144];
    int? best;
    int minCount = 999;
    for (final ch in dfsChannels) {
      final count = channelUsage[ch] ?? 0;
      if (count < minCount) {
        minCount = count;
        best = ch;
      }
    }
    return best;
  }
}
