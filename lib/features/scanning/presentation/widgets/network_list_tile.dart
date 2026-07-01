import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/signal_utils.dart';
import '../../../core/utils/channel_utils.dart';
import '../../domain/models/scan_result.dart';

class NetworkListTile extends StatelessWidget {
  final ScanResult result;

  const NetworkListTile({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final quality = SignalUtils.fromRssi(result.rssi);
    final band = ChannelUtils.frequencyToBand(result.frequencyMhz);
    final channel = result.channel;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: SignalUtils.buildBars(result.rssi, barWidth: 5),
        ),
        title: Text(
          result.network.displayName,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Wrap(
            spacing: 8,
            children: [
              _Chip(
                text: '${result.rssi} dBm',
                color: quality.color,
              ),
              _Chip(
                text: 'Ch $channel',
                color: AppColors.onSurface2,
              ),
              _Chip(
                text: band.label,
                color: band.color,
              ),
              if (!result.network.isOpen)
                const _Chip(
                  text: '🔒',
                  color: AppColors.onSurface2,
                ),
            ],
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              quality.label,
              style: TextStyle(
                color: quality.color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '${SignalUtils.rssiToPercent(result.rssi)}%',
              style: const TextStyle(
                color: AppColors.onSurface2,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  final Color color;

  const _Chip({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
