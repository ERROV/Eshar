import 'package:flutter/material.dart';
import 'package:internet_speed_test/internet_speed_test.dart';
import '../../../../core/theme/app_colors.dart';

/// Speed test card with download/upload/latency display.
class SpeedTestCard extends StatefulWidget {
  const SpeedTestCard({super.key});

  @override
  State<SpeedTestCard> createState() => _SpeedTestCardState();
}

class _SpeedTestCardState extends State<SpeedTestCard> {
  final _speedTest = InternetSpeedTest();
  bool _isTesting = false;
  double? _downloadSpeed;
  double? _uploadSpeed;
  int? _latencyMs;

  Future<void> _runTest() async {
    setState(() {
      _isTesting = true;
      _downloadSpeed = null;
      _uploadSpeed = null;
      _latencyMs = null;
    });

    final stopwatch = Stopwatch()..start();

    try {
      // Download test
      _speedTest.startDownloadTesting(
        onDone: (double transferRate, TransferRate unit) {
          setState(() {
            _downloadSpeed = transferRate;
          });
        },
        onError: (String errorMsg, String detailedError) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Download test failed: $errorMsg')),
            );
          }
        },
      );

      // Upload test
      _speedTest.startUploadTesting(
        onDone: (double transferRate, TransferRate unit) {
          setState(() {
            _uploadSpeed = transferRate;
            _latencyMs = stopwatch.elapsedMilliseconds;
            _isTesting = false;
          });
          stopwatch.stop();
        },
        onError: (String errorMsg, String detailedError) {
          setState(() => _isTesting = false);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Upload test failed: $errorMsg')),
            );
          }
        },
      );
    } catch (e) {
      setState(() => _isTesting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.speed, color: AppColors.primary, size: 20),
                const SizedBox(width: 8),
                Text('Speed Test', style: Theme.of(context).textTheme.titleMedium),
                const Spacer(),
                if (!_isTesting)
                  ElevatedButton.icon(
                    onPressed: _runTest,
                    icon: const Icon(Icons.play_arrow, size: 18),
                    label: const Text('Start'),
                  )
                else
                  const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _SpeedMetric(
                  icon: Icons.download,
                  label: 'Download',
                  value: _downloadSpeed != null
                      ? '${_downloadSpeed!.toStringAsFixed(1)} Mbps'
                      : '—',
                  color: AppColors.signalExcellent,
                ),
                _SpeedMetric(
                  icon: Icons.upload,
                  label: 'Upload',
                  value: _uploadSpeed != null
                      ? '${_uploadSpeed!.toStringAsFixed(1)} Mbps'
                      : '—',
                  color: AppColors.band5,
                ),
                _SpeedMetric(
                  icon: Icons.timer,
                  label: 'Latency',
                  value: _latencyMs != null ? '${_latencyMs} ms' : '—',
                  color: AppColors.band6,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SpeedMetric extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _SpeedMetric({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
