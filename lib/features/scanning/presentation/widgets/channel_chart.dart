import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/channel_utils.dart';
import '../../domain/models/scan_result.dart';

/// Bar chart showing network distribution across channels.
class ChannelChart extends StatelessWidget {
  final List<ScanResult> results;

  const ChannelChart({super.key, required this.results});

  @override
  Widget build(BuildContext context) {
    // Group by channel
    final channelCount = <int, int>{};
    for (final r in results) {
      final ch = r.channel;
      if (ch > 0) {
        channelCount[ch] = (channelCount[ch] ?? 0) + 1;
      }
    }

    if (channelCount.isEmpty) {
      return const Center(
        child: Text('No channel data available'),
      );
    }

    final maxChannel = channelCount.keys.reduce((a, b) => a > b ? a : b);
    final displayChannels = List.generate(
      maxChannel + 1,
      (i) => i,
    ).where((ch) => ch > 0).toList();

    // Limit display for readability
    final limited = displayChannels.length > 20
        ? displayChannels.where((ch) =>
            channelCount[ch] != null || ch <= 14 || ch % 4 == 0)
        : displayChannels;

    final bars = <BarChartGroupData>[];
    for (final ch in limited) {
      final count = channelCount[ch] ?? 0;
      final is24 = ch <= 14;
      final isNonOverlap = ChannelUtils.isNonOverlapping(ch);

      bars.add(
        BarChartGroupData(
          x: ch,
          barRods: [
            BarChartRodData(
              toY: count.toDouble(),
              color: is24
                  ? (isNonOverlap ? AppColors.band24 : AppColors.band24.withOpacity(0.4))
                  : AppColors.band5,
              width: 12,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Legend
            Row(
              children: [
                _LegendDot(color: AppColors.band24, label: '2.4 GHz'),
                const SizedBox(width: 16),
                _LegendDot(color: AppColors.band5, label: '5 GHz'),
                const SizedBox(width: 16),
                _LegendDot(
                  color: AppColors.band24.withOpacity(0.4),
                  label: 'Overlapping',
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Best 2.4 GHz channel: ${ChannelUtils.bestChannel24(channelCount) ?? "N/A"}',
              style: const TextStyle(color: AppColors.signalGood, fontSize: 13),
            ),
            Text(
              'Best 5 GHz channel: ${ChannelUtils.bestChannel5(channelCount) ?? "N/A"}',
              style: const TextStyle(color: AppColors.signalGood, fontSize: 13),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 250,
              child: BarChart(
                BarChartData(
                  barGroups: bars,
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: const TextStyle(
                              color: AppColors.onSurface2,
                              fontSize: 10,
                            ),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 30,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: const TextStyle(
                              color: AppColors.onSurface2,
                              fontSize: 10,
                            ),
                          );
                        },
                      ),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  gridData: const FlGridData(show: false),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(color: AppColors.onSurface2, fontSize: 12)),
      ],
    );
  }
}
