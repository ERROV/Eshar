import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class AddRoomDialog extends StatefulWidget {
  final void Function(String name) onAdd;

  const AddRoomDialog({super.key, required this.onAdd});

  @override
  State<AddRoomDialog> createState() => _AddRoomDialogState();
}

class _AddRoomDialogState extends State<AddRoomDialog> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  // Quick-add room suggestions
  final _suggestions = [
    'Living Room',
    'Bedroom',
    'Kitchen',
    'Office',
    'Bathroom',
    'Garage',
    'Basement',
  ];

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surface,
      title: const Text('Add Room'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _controller,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Room Name',
                hintText: 'e.g. Living Room',
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Enter a room name' : null,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: _suggestions.map((s) {
                return ActionChip(
                  label: Text(s, style: const TextStyle(fontSize: 12)),
                  onPressed: () {
                    _controller.text = s;
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState?.validate() ?? false) {
              widget.onAdd(_controller.text.trim());
            }
          },
          child: const Text('Add'),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
