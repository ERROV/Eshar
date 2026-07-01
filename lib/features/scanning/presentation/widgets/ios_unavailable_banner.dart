import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// Banner shown on iOS when scanning features are unavailable.
class IosUnavailableBanner extends StatelessWidget {
  const IosUnavailableBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.band5.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.info_outline,
                size: 48,
                color: AppColors.band5,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Network Scanning\nNot Available on iOS',
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'Apple blocks third-party apps from scanning surrounding '
              'Wi-Fi networks. This is a system limitation that affects '
              'all apps on iOS.\n\n'
              'You can still use:\n'
              '• Connection diagnostics\n'
              '• Signal room mapping\n'
              '• Router advisor\n'
              '• History tracking',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.onSurface2,
                    height: 1.6,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
