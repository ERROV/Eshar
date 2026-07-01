import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/signal_utils.dart';
import '../../domain/providers/history_provider.dart';
import '../../domain/models/history_entry.dart';
import 'widgets/trend_chart.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(historyProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        actions: [
          if (entries.isNotEmpty)
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'clear') {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      backgroundColor: AppColors.surface,
                      title: const Text('Clear History'),
                      content: const Text(
                          'Delete all history entries? This cannot be undone.'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(),
                          child: const Text('Cancel'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            ref.read(historyProvider.notifier).clearAll();
                            Navigator.of(ctx).pop();
                          },
                          child: const Text('Clear All'),
                        ),
                      ],
                    ),
                  );
                }
              },
              itemBuilder: (_) => [
                const PopupMenuItem(
                  value: 'clear',
                  child: Row(
                    children: [
                      Icon(Icons.delete_outline, size: 18),
                      SizedBox(width: 8),
                      Text('Clear History'),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
      body: entries.isEmpty
          ? _buildEmptyState(context)
          : _buildContent(context, entries),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.history, size: 64, color: AppColors.onSurface2),
          const SizedBox(height: 16),
          Text(
            'No history yet',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.onSurface2,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Run a speed test or scan to start building your history.',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, List<HistoryEntry> entries) {
    final dateFormat = DateFormat('MMM d, h:mm a');

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Trend chart
        if (entries.length >= 2) ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Signal Trend',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 200,
                    child: TrendChart(entries: entries),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],

        // Entry list
        ...entries.reversed.map((entry) {
          final quality = SignalUtils.fromRssi(entry.rssi);
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Row(
                mainAxisSize: MainAxisSize.min,
                children: SignalUtils.buildBars(entry.rssi),
              ),
              title: Text(
                entry.ssid.isEmpty ? 'Unknown' : entry.ssid,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                dateFormat.format(entry.timestamp),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${entry.rssi} dBm',
                    style: TextStyle(
                      color: quality.color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (entry.hasSpeedData)
                    Text(
                      '↓${entry.downloadSpeedMbps!.toStringAsFixed(0)} Mbps',
                      style: const TextStyle(
                        color: AppColors.onSurface2,
                        fontSize: 11,
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
