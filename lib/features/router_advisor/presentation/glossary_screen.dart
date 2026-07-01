import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// Glossary of Wi-Fi terms to help users understand recommendations.
class GlossaryScreen extends StatelessWidget {
  const GlossaryScreen({super.key});

  static const List<_GlossaryEntry> _entries = [
    _GlossaryEntry(
      term: 'RSSI (Received Signal Strength Indicator)',
      definition:
          'A measurement of how well your device can hear the Wi-Fi signal. '
          'Measured in dBm (negative numbers). Closer to 0 is stronger: '
          '-30 dBm is excellent, -80 dBm is barely connected.',
    ),
    _GlossaryEntry(
      term: 'Wi-Fi 5 (802.11ac)',
      definition:
          'Released in 2014. Operates on 5 GHz only. Speeds up to ~3.5 Gbps. '
          'Still very capable for most homes.',
    ),
    _GlossaryEntry(
      term: 'Wi-Fi 6 (802.11ax)',
      definition:
          'Released in 2019. Operates on 2.4 GHz + 5 GHz. Better at handling '
          'many devices simultaneously. Speeds up to ~9.6 Gbps. Current standard.',
    ),
    _GlossaryEntry(
      term: 'Wi-Fi 6E',
      definition:
          'Wi-Fi 6 extended to the 6 GHz band. Opens up a lot of new, '
          'uncrowded channels. Requires 6E-capable devices to benefit.',
    ),
    _GlossaryEntry(
      term: 'Wi-Fi 7 (802.11be)',
      definition:
          'Released in 2024. The newest standard. Uses 320 MHz channels for '
          'extreme speeds. Still very few devices support it.',
    ),
    _GlossaryEntry(
      term: 'Mesh Wi-Fi',
      definition:
          'A system of multiple router units (nodes) that work together to '
          'blanket your home in Wi-Fi. Eliminates dead zones better than a '
          'single router. Best for large homes or homes with thick walls.',
    ),
    _GlossaryEntry(
      term: 'Dual-Band / Tri-Band',
      definition:
          'Dual-band routers use 2.4 GHz + 5 GHz. Tri-band adds either a '
          'second 5 GHz or a 6 GHz band. More bands = less congestion when '
          'many devices are connected.',
    ),
    _GlossaryEntry(
      term: 'Channel',
      definition:
          'A slice of the Wi-Fi frequency spectrum. In 2.4 GHz, only channels '
          '1, 6, and 11 don\'t overlap. In 5 GHz, there are many more non-overlapping '
          'channels available.',
    ),
    _GlossaryEntry(
      term: 'DFS Channels',
      definition:
          'Dynamic Frequency Selection channels in 5 GHz (channels 52–144). '
          'Shared with radar systems. Less congested but may occasionally '
          'cause brief disconnections if radar is detected.',
    ),
    _GlossaryEntry(
      term: 'MU-MIMO',
      definition:
          'Multi-User Multiple Input Multiple Output. Allows the router to '
          'talk to multiple devices simultaneously instead of one at a time. '
          'Improves performance when many devices are active.',
    ),
    _GlossaryEntry(
      term: 'OFDMA',
      definition:
          'Orthogonal Frequency Division Multiple Access. A Wi-Fi 6 feature '
          'that splits a channel into sub-channels, serving multiple devices '
          'in a single transmission. Great for reducing latency.',
    ),
    _GlossaryEntry(
      term: 'WPA3',
      definition:
          'The latest Wi-Fi security protocol. Stronger encryption than WPA2. '
          'Includes brute-force attack protection. Recommended for new routers.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wi-Fi Glossary')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _entries.length,
        itemBuilder: (context, index) {
          final entry = _entries[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              title: Text(
                entry.term,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              children: [
                Text(
                  entry.definition,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        height: 1.5,
                      ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _GlossaryEntry {
  final String term;
  final String definition;

  const _GlossaryEntry({required this.term, required this.definition});
}
