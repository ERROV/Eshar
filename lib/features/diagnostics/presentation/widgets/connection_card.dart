import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/signal_utils.dart';
import '../../../core/utils/channel_utils.dart';
import '../../domain/models/connection_info.dart';

/// Displays current Wi-Fi connection details in a card format.
class ConnectionCard extends StatelessWidget {
  final ConnectionInfo info;

  const ConnectionCard({super.key, required this.info});

  @override
  Widget build(BuildContext context) {
    final quality = info.signalQuality;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Header: SSID + Signal bars
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        info.displayName,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Connected • ${info.ipAddress}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                Row(
                  children: SignalUtils.buildBars(info.rssi, barWidth: 6),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Metrics grid
            Row(
              children: [
                _MetricTile(
                  label: 'Signal',
                  value: '${info.rssi} dBm',
                  color: quality.color,
                  icon: Icons.signal_cellular_alt,
                ),
                _MetricTile(
                  label: 'Quality',
                  value: quality.label,
                  color: quality.color,
                  icon: Icons.speed,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _MetricTile(
                  label: 'Channel',
                  value: info.frequencyMhz > 0 ? '${info.channel}' : 'N/A',
                  color: AppColors.onSurface,
                  icon: Icons.settings_input_antenna,
                ),
                _MetricTile(
                  label: 'Band',
                  value: info.frequencyMhz > 0
                      ? info.band.label
                      : 'N/A',
                  color: info.frequencyMhz > 0 ? info.band.color : AppColors.onSurface2,
                  icon: Icons.wifi_tethering,
                ),
              ],
            ),
            if (info.linkSpeedMbps != null) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  _MetricTile(
                    label: 'Link Speed',
                    value: '${info.linkSpeedMbps} Mbps',
                    color: AppColors.primary,
                    icon: Icons.swap_horiz,
                  ),
                  _MetricTile(
                    label: 'BSSID',
                    value: info.bssid.isNotEmpty
                        ? info.bssid.substring(0, info.bssid.length > 12 ? 12 : info.bssid.length)
                        : 'Unknown',
                    color: AppColors.onSurface2,
                    icon: Icons.fingerprint,
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _MetricTile({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.background.withOpacity(0.4),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Text(
                    value,
                    style: TextStyle(
                      color: color,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
