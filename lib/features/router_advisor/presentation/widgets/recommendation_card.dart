import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/models/router_recommendation.dart';

class RecommendationCard extends StatelessWidget {
  final RouterRecommendation router;
  final int rank;

  const RecommendationCard({
    super.key,
    required this.router,
    required this.rank,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                if (rank == 1)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.signalExcellent.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      '⭐ Best Match',
                      style: TextStyle(
                        color: AppColors.signalExcellent,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                const Spacer(),
                // Score badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _scoreColor(router.score).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${router.score}% match',
                    style: TextStyle(
                      color: _scoreColor(router.score),
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Router name
            Text(
              router.name,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(
              '${router.brand} • \$${router.priceUsd.toStringAsFixed(0)}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),

            // Tags
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                _tag(router.wifiStandard.label, AppColors.band5),
                _tag(router.isMesh ? 'Mesh (${router.meshNodes} nodes)' : 'Single Router', AppColors.band6),
                _tag('Up to ${router.maxCoverageSqFt} sq ft', AppColors.onSurface2),
                _tag('${router.maxDevices} devices', AppColors.onSurface2),
              ],
            ),
            const SizedBox(height: 12),

            // Pros
            if (router.pros.isNotEmpty) ...[
              const Text('✓ Pros:',
                  style: TextStyle(
                      color: AppColors.signalGood,
                      fontWeight: FontWeight.w600,
                      fontSize: 13)),
              ...router.pros.map((p) => Padding(
                    padding: const EdgeInsets.only(left: 8, top: 2),
                    child: Text(
                      '• $p',
                      style: const TextStyle(color: AppColors.onSurface2, fontSize: 13),
                    ),
                  )),
            ],
            const SizedBox(height: 8),

            // Cons
            if (router.cons.isNotEmpty) ...[
              const Text('✗ Cons:',
                  style: TextStyle(
                      color: AppColors.signalWeak,
                      fontWeight: FontWeight.w600,
                      fontSize: 13)),
              ...router.cons.map((c) => Padding(
                    padding: const EdgeInsets.only(left: 8, top: 2),
                    child: Text(
                      '• $c',
                      style: const TextStyle(color: AppColors.onSurface2, fontSize: 13),
                    ),
                  )),
            ],
          ],
        ),
      ),
    );
  }

  Color _scoreColor(int score) {
    if (score >= 80) return AppColors.signalExcellent;
    if (score >= 60) return AppColors.signalGood;
    if (score >= 40) return AppColors.signalFair;
    return AppColors.signalWeak;
  }

  Widget _tag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.3)),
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
