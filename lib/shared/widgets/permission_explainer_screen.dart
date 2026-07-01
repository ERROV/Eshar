import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Full-screen explainer shown BEFORE the OS permission dialog.
/// Explains why the app needs the permission in plain English.
class PermissionExplainerScreen extends StatelessWidget {
  final String type; // 'location', 'wifi'

  const PermissionExplainerScreen({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const Spacer(),
              Icon(
                _iconForType(type),
                size: 80,
                color: AppColors.primary,
              ),
              const SizedBox(height: 32),
              Text(
                _titleForType(type),
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                _descriptionForType(type),
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.onSurface2,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('Grant Permission'),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text(
                  'Not Now',
                  style: TextStyle(color: AppColors.onSurface2),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  IconData _iconForType(String type) {
    switch (type) {
      case 'location':
        return Icons.location_on_outlined;
      case 'wifi':
        return Icons.wifi;
      default:
        return Icons.security;
    }
  }

  String _titleForType(String type) {
    switch (type) {
      case 'location':
        return 'WiFi Scout needs Location access';
      case 'wifi':
        return 'WiFi Scout needs Wi-Fi access';
      default:
        return 'Permission Required';
    }
  }

  String _descriptionForType(String type) {
    switch (type) {
      case 'location':
        return 'Android requires Location permission to scan nearby Wi-Fi '
            'networks. We only use this for Wi-Fi analysis — never for '
            'tracking your location.\n\n'
            'This is a system requirement that applies to all apps that '
            'analyze Wi-Fi networks.';
      case 'wifi':
        return 'WiFi Scout needs access to Wi-Fi state information to '
            'display your current connection details and analyze nearby '
            'networks.';
      default:
        return 'This permission is required for WiFi Scout to function.';
    }
  }
}
