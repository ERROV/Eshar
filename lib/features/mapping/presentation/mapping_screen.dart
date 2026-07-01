import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../diagnostics/domain/providers/diagnostics_provider.dart';
import '../../domain/providers/mapping_provider.dart';
import 'widgets/room_card.dart';
import 'widgets/add_room_dialog.dart';

class MappingScreen extends ConsumerWidget {
  const MappingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mappingState = ref.watch(mappingProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Signal Map'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddRoomDialog(context, ref),
            tooltip: 'Add Room',
          ),
        ],
      ),
      body: mappingState.rooms.isEmpty
          ? _buildEmptyState(context, ref)
          : _buildRoomList(context, ref, mappingState),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _recordMeasurement(context, ref),
        icon: const Icon(Icons.add_location),
        label: const Text('Record Signal'),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, WidgetRef ref) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.map_outlined, size: 64, color: AppColors.onSurface2),
          const SizedBox(height: 16),
          Text(
            'No rooms added yet',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.onSurface2,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Add rooms to map signal strength across your home',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => _showAddRoomDialog(context, ref),
            icon: const Icon(Icons.add),
            label: const Text('Add First Room'),
          ),
        ],
      ),
    );
  }

  Widget _buildRoomList(BuildContext context, WidgetRef ref, MappingState state) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: state.rooms.length,
      itemBuilder: (context, index) {
        final room = state.rooms[index];
        return RoomCard(
          room: room,
          isActive: room.roomId == state.activeRoomId,
          onTap: () =>
              ref.read(mappingProvider.notifier).setActiveRoom(room.roomId),
          onDelete: () =>
              ref.read(mappingProvider.notifier).removeRoom(room.roomId),
        );
      },
    );
  }

  void _showAddRoomDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AddRoomDialog(
        onAdd: (name) {
          ref.read(mappingProvider.notifier).addRoom(name);
          Navigator.of(ctx).pop();
        },
      ),
    );
  }

  Future<void> _recordMeasurement(BuildContext context, WidgetRef ref) async {
    final state = ref.read(mappingProvider);
    if (state.activeRoom == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add and select a room first')),
      );
      return;
    }

    // Get current RSSI
    final service = ref.read(wifiServiceProvider);
    final rssi = await service.getCurrentRssi();

    if (rssi == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to read signal strength')),
      );
      return;
    }

    ref.read(mappingProvider.notifier).addMeasurement(rssi);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Recorded: $rssi dBm in ${state.activeRoom!.roomName}'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
