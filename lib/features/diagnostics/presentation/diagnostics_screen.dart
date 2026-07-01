import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../domain/providers/diagnostics_provider.dart';
import 'widgets/connection_card.dart';
import 'widgets/speed_test_card.dart';

class DiagnosticsScreen extends ConsumerWidget {
  const DiagnosticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connectionAsync = ref.watch(connectionInfoProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('WiFi Scout'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.invalidate(connectionInfoProvider);
              ref.invalidate(currentRssiProvider);
            },
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(connectionInfoProvider);
          ref.invalidate(currentRssiProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Connection info card
            connectionAsync.when(
              data: (info) {
                if (info == null) {
                  return _buildNotConnectedCard(context);
                }
                return ConnectionCard(info: info);
              },
              loading: () => const _LoadingCard(),
              error: (err, _) => _ErrorCard(message: err.toString()),
            ),
            const SizedBox(height: 16),

            // Speed test card
            const SpeedTestCard(),
            const SizedBox(height: 16),

            // Quick tips
            _buildTipsCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildNotConnectedCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(Icons.wifi_off, size: 48, color: AppColors.signalDead),
            const SizedBox(height: 12),
            Text(
              'Not Connected to Wi-Fi',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Connect to a Wi-Fi network to see diagnostics.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTipsCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.lightbulb_outline, color: AppColors.primary, size: 20),
                const SizedBox(width: 8),
                Text('Quick Tips', style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 12),
            _tipItem(
              'Signal above -50 dBm is excellent for any activity',
              AppColors.signalExcellent,
            ),
            _tipItem(
              '5 GHz is faster but has shorter range than 2.4 GHz',
              AppColors.band5,
            ),
            _tipItem(
              'Check Signal Map to find dead zones in your home',
              AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _tipItem(String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: AppColors.onSurface2, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingCard extends StatelessWidget {
  const _LoadingCard();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(40),
        child: Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  final String message;
  const _ErrorCard({required this.message});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(Icons.error_outline, color: AppColors.signalWeak, size: 40),
            const SizedBox(height: 12),
            Text(
              'Unable to read connection info',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
