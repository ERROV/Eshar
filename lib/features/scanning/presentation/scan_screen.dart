import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../diagnostics/domain/providers/diagnostics_provider.dart';
import '../../domain/providers/scan_provider.dart';
import 'widgets/network_list_tile.dart';
import 'widgets/channel_chart.dart';
import 'widgets/ios_unavailable_banner.dart';

class ScanScreen extends ConsumerWidget {
  const ScanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSupported = ref.watch(isScanningSupportedProvider);
    final scanState = ref.watch(scanProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Network Scanner'),
        actions: [
          if (isSupported)
            IconButton(
              icon: scanState.isScanning
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.refresh),
              onPressed:
                  scanState.isScanning ? null : () => ref.read(scanProvider.notifier).scan(),
              tooltip: 'Scan',
            ),
        ],
      ),
      body: !isSupported
          ? const IosUnavailableBanner()
          : _buildScanContent(context, ref, scanState),
    );
  }

  Widget _buildScanContent(BuildContext context, WidgetRef ref, ScanState scanState) {
    if (scanState.isScanning && scanState.results.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (scanState.error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppColors.signalWeak),
            const SizedBox(height: 12),
            Text(scanState.error!, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ref.read(scanProvider.notifier).scan(),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (scanState.results.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.radar, size: 64, color: AppColors.onSurface2),
            const SizedBox(height: 16),
            Text(
              'No scan results yet',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.onSurface2,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the scan button to discover nearby networks',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => ref.read(scanProvider.notifier).scan(),
              icon: const Icon(Icons.radar),
              label: const Text('Start Scan'),
            ),
          ],
        ),
      );
    }

    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          // Tab bar
          Container(
            color: AppColors.surface,
            child: const TabBar(
              tabs: [
                Tab(text: 'Networks'),
                Tab(text: 'Channels'),
              ],
              indicatorColor: AppColors.primary,
            ),
          ),
          // Tab content
          Expanded(
            child: TabBarView(
              children: [
                // Networks list
                _buildNetworkList(context, scanState),
                // Channel chart
                ChannelChart(results: scanState.results),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNetworkList(BuildContext context, ScanState scanState) {
    // Sort by RSSI (strongest first)
    final sorted = List.of(scanState.results)
      ..sort((a, b) => b.rssi.compareTo(a.rssi));

    // Deduplicate by BSSID
    final unique = <String, dynamic>{};
    for (final r in sorted) {
      unique.putIfAbsent(r.bssid, () => r);
    }
    final deduped = unique.values.cast<dynamic>().toList();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: deduped.length,
      itemBuilder: (context, index) {
        final result = sorted[index];
        return NetworkListTile(result: result);
      },
    );
  }
}
