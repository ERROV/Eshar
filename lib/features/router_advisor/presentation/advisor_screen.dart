import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../domain/providers/advisor_provider.dart';
import '../../domain/models/advisor_answers.dart';
import 'widgets/question_card.dart';
import 'widgets/recommendation_card.dart';

class AdvisorScreen extends ConsumerWidget {
  const AdvisorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final advisorState = ref.watch(advisorProvider);

    // If recommendations are generated, show them
    if (advisorState.recommendations != null) {
      return _buildResults(context, ref, advisorState);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Router Advisor'),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu_book_outlined),
            onPressed: () => context.go('/glossary'),
            tooltip: 'Glossary',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Intro
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Icon(Icons.router, size: 40, color: AppColors.primary),
                    const SizedBox(height: 12),
                    Text(
                      'Find Your Perfect Router',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Answer a few questions and we\'ll recommend the best routers for your home.',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Questions
            _buildQuestionFlow(context, ref, advisorState),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionFlow(
      BuildContext context, WidgetRef ref, AdvisorState state) {
    return Column(
      children: [
        // Q1: Home size
        QuestionCard(
          title: 'How big is your home?',
          children: HomeSize.values.map((size) {
            return ChoiceChip(
              label: Text(size.label),
              selected: state.homeSize == size,
              selectedColor: AppColors.primary.withOpacity(0.2),
              onSelected: (selected) {
                if (selected) ref.read(advisorProvider.notifier).setHomeSize(size);
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 12),

        // Q2: Device count
        if (state.homeSize != null) ...[
          QuestionCard(
            title: 'How many devices connect?',
            children: [
              Row(
                children: [
                  Expanded(
                    child: Slider(
                      value: state.deviceCount.toDouble(),
                      min: 1,
                      max: 50,
                      divisions: 49,
                      label: '${state.deviceCount}',
                      onChanged: (v) => ref
                          .read(advisorProvider.notifier)
                          .setDeviceCount(v.round()),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${state.deviceCount}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
        ],

        // Q3: Usage profile
        if (state.homeSize != null) ...[
          QuestionCard(
            title: 'What do you use Wi-Fi for?',
            children: UsageProfile.values.map((profile) {
              return ChoiceChip(
                label: Text(profile.label),
                selected: state.usageProfile == profile,
                selectedColor: AppColors.primary.withOpacity(0.2),
                onSelected: (selected) {
                  if (selected) {
                    ref.read(advisorProvider.notifier).setUsageProfile(profile);
                  }
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
        ],

        // Q4: Budget
        if (state.usageProfile != null) ...[
          QuestionCard(
            title: 'What\'s your budget?',
            children: BudgetRange.values.map((budget) {
              return ChoiceChip(
                label: Text(budget.label),
                selected: state.budget == budget,
                selectedColor: AppColors.primary.withOpacity(0.2),
                onSelected: (selected) {
                  if (selected) {
                    ref.read(advisorProvider.notifier).setBudget(budget);
                  }
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
        ],

        // Q5: Advanced options
        if (state.budget != null) ...[
          QuestionCard(
            title: 'Additional preferences',
            children: [
              SwitchListTile(
                title: const Text('I have Wi-Fi dead zones'),
                value: state.hasDeadZones,
                activeColor: AppColors.primary,
                onChanged: (v) =>
                    ref.read(advisorProvider.notifier).setHasDeadZones(v),
              ),
              SwitchListTile(
                title: const Text('Gaming is a priority'),
                value: state.gamingPriority,
                activeColor: AppColors.primary,
                onChanged: (v) =>
                    ref.read(advisorProvider.notifier).setGamingPriority(v),
              ),
              SwitchListTile(
                title: const Text('Many smart home devices'),
                value: state.smartHomeHeavy,
                activeColor: AppColors.primary,
                onChanged: (v) =>
                    ref.read(advisorProvider.notifier).setSmartHomeHeavy(v),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Wall thickness'),
                    SegmentedButton<int>(
                      segments: const [
                        ButtonSegment(value: 1, label: Text('Thin')),
                        ButtonSegment(value: 2, label: Text('Medium')),
                        ButtonSegment(value: 3, label: Text('Thick')),
                      ],
                      selected: {state.wallThickness},
                      onSelectionChanged: (s) => ref
                          .read(advisorProvider.notifier)
                          .setWallThickness(s.first),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                ref.read(advisorProvider.notifier).generateRecommendations();
              },
              icon: const Icon(Icons.auto_awesome),
              label: const Text('Get Recommendations'),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildResults(
      BuildContext context, WidgetRef ref, AdvisorState state) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recommendations'),
        actions: [
          IconButton(
            icon: const Icon(Icons.compare_arrows),
            onPressed: () => context.go('/comparison'),
            tooltip: 'Compare',
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.read(advisorProvider.notifier).reset(),
            tooltip: 'Start Over',
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: state.recommendations!.length,
        itemBuilder: (context, index) {
          final router = state.recommendations![index];
          return RecommendationCard(
            router: router,
            rank: index + 1,
          );
        },
      ),
    );
  }
}
