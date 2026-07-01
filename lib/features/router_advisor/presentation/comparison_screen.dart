import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../domain/providers/advisor_provider.dart';
import '../../domain/models/router_recommendation.dart';

/// Side-by-side comparison of recommended routers.
class ComparisonScreen extends ConsumerWidget {
  const ComparisonScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(advisorProvider);
    final routers = state.recommendations;

    if (routers == null || routers.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Compare Routers')),
        body: const Center(child: Text('No recommendations to compare')),
      );
    }

    // Take top 3 for comparison
    final top3 = routers.take(3).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Compare Routers')),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columnSpacing: 24,
          columns: const [
            DataColumn(label: Text('Feature')),
            ...List.generate(3, (_) => DataColumn(label: Text('Router'))),
          ],
          rows: [
            _buildRow('Name', top3.map((r) => r.name).toList()),
            _buildRow('Brand', top3.map((r) => r.brand).toList()),
            _buildRow('Price', top3.map((r) => '\$${r.priceUsd.toStringAsFixed(0)}').toList()),
            _buildRow('Wi-Fi', top3.map((r) => r.wifiStandard.label.split(' ').first).toList()),
            _buildRow('Mesh', top3.map((r) => r.isMesh ? 'Yes' : 'No').toList()),
            _buildRow('Coverage', top3.map((r) => '${r.maxCoverageSqFt} sq ft').toList()),
            _buildRow('Max Devices', top3.map((r) => '${r.maxDevices}').toList()),
            _buildRow('Match Score', top3.map((r) => '${r.score}%').toList()),
          ],
        ),
      ),
    );
  }

  DataRow _buildRow(String feature, List<String> values) {
    // Pad to 3 columns if fewer
    while (values.length < 3) {
      values.add('—');
    }
    return DataRow(
      cells: [
        DataCell(Text(
          feature,
          style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.onSurface2),
        )),
        ...values.map((v) => DataCell(Text(v))),
      ],
    );
  }
}
