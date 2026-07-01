import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/signal_utils.dart';
import '../../domain/models/room_measurement.dart';

class RoomCard extends StatelessWidget {
  final RoomMeasurement room;
  final bool isActive;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const RoomCard({
    super.key,
    required this.room,
    required this.isActive,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final avgRssi = room.averageRssi;
    final quality = avgRssi == 0
        ? null
        : SignalUtils.fromRssi(avgRssi.round());

    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        color: isActive ? AppColors.card : AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: isActive ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(
                    Icons.meeting_room_outlined,
                    color: isActive ? AppColors.primary : AppColors.onSurface2,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          room.roomName,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          '${room.measurements.length} measurement${room.measurements.length == 1 ? '' : 's'}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  if (quality != null) ...[
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: SignalUtils.buildBars(avgRssi.round()),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      quality.label,
                      style: TextStyle(
                        color: quality.color,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                  IconButton(
                    icon: const Icon(Icons.delete_outline, size: 20),
                    onPressed: onDelete,
                    color: AppColors.onSurface2,
                  ),
                ],
              ),
              if (room.measurements.isNotEmpty) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.background.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      _Stat(
                        label: 'Average',
                        value: '${avgRssi.toStringAsFixed(0)} dBm',
                        color: quality?.color ?? AppColors.onSurface,
                      ),
                      _Stat(
                        label: 'Best',
                        value: '${room.bestRssi} dBm',
                        color: AppColors.signalExcellent,
                      ),
                      _Stat(
                        label: 'Worst',
                        value: '${room.worstRssi} dBm',
                        color: AppColors.signalWeak,
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _Stat({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
