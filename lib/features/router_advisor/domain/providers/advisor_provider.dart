import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/advisor_answers.dart';
import '../models/router_recommendation.dart';
import '../logic/recommendation_engine.dart';

class AdvisorState {
  final int currentQuestionIndex;
  final HomeSize? homeSize;
  final int deviceCount;
  final UsageProfile? usageProfile;
  final BudgetRange? budget;
  final bool needsMesh;
  final bool hasDeadZones;
  final int wallThickness;
  final bool gamingPriority;
  final bool smartHomeHeavy;
  final List<RouterRecommendation>? recommendations;

  const AdvisorState({
    this.currentQuestionIndex = 0,
    this.homeSize,
    this.deviceCount = 5,
    this.usageProfile,
    this.budget,
    this.needsMesh = false,
    this.hasDeadZones = false,
    this.wallThickness = 2,
    this.gamingPriority = false,
    this.smartHomeHeavy = false,
    this.recommendations,
  });

  AdvisorState copyWith({
    int? currentQuestionIndex,
    HomeSize? homeSize,
    int? deviceCount,
    UsageProfile? usageProfile,
    BudgetRange? budget,
    bool? needsMesh,
    bool? hasDeadZones,
    int? wallThickness,
    bool? gamingPriority,
    bool? smartHomeHeavy,
    List<RouterRecommendation>? recommendations,
  }) =>
      AdvisorState(
        currentQuestionIndex:
            currentQuestionIndex ?? this.currentQuestionIndex,
        homeSize: homeSize ?? this.homeSize,
        deviceCount: deviceCount ?? this.deviceCount,
        usageProfile: usageProfile ?? this.usageProfile,
        budget: budget ?? this.budget,
        needsMesh: needsMesh ?? this.needsMesh,
        hasDeadZones: hasDeadZones ?? this.hasDeadZones,
        wallThickness: wallThickness ?? this.wallThickness,
        gamingPriority: gamingPriority ?? this.gamingPriority,
        smartHomeHeavy: smartHomeHeavy ?? this.smartHomeHeavy,
        recommendations: recommendations ?? this.recommendations,
      );

  bool get isComplete =>
      homeSize != null &&
      usageProfile != null &&
      budget != null;
}

class AdvisorNotifier extends StateNotifier<AdvisorState> {
  AdvisorNotifier() : super(const AdvisorState());

  void setHomeSize(HomeSize size) =>
      state = state.copyWith(homeSize: size, currentQuestionIndex: 1);

  void setDeviceCount(int count) =>
      state = state.copyWith(deviceCount: count);

  void setUsageProfile(UsageProfile profile) =>
      state = state.copyWith(usageProfile: profile);

  void setBudget(BudgetRange budget) =>
      state = state.copyWith(budget: budget);

  void setNeedsMesh(bool value) =>
      state = state.copyWith(needsMesh: value);

  void setHasDeadZones(bool value) =>
      state = state.copyWith(hasDeadZones: value);

  void setWallThickness(int value) =>
      state = state.copyWith(wallThickness: value);

  void setGamingPriority(bool value) =>
      state = state.copyWith(gamingPriority: value);

  void setSmartHomeHeavy(bool value) =>
      state = state.copyWith(smartHomeHeavy: value);

  void nextQuestion() =>
      state = state.copyWith(currentQuestionIndex: state.currentQuestionIndex + 1);

  void previousQuestion() =>
      state = state.copyWith(
        currentQuestionIndex:
            (state.currentQuestionIndex - 1).clamp(0, 99),
      );

  void generateRecommendations() {
    if (!state.isComplete) return;

    final answers = AdvisorAnswers(
      homeSize: state.homeSize!,
      deviceCount: state.deviceCount,
      usageProfile: state.usageProfile!,
      budget: state.budget!,
      needsMesh: state.needsMesh,
      hasDeadZones: state.hasDeadZones,
      wallThickness: state.wallThickness,
      gamingPriority: state.gamingPriority,
      smartHomeHeavy: state.smartHomeHeavy,
    );

    final results = RecommendationEngine.recommend(answers);
    state = state.copyWith(recommendations: results);
  }

  void reset() {
    state = const AdvisorState();
  }
}

final advisorProvider =
    StateNotifierProvider<AdvisorNotifier, AdvisorState>((ref) {
  return AdvisorNotifier();
});
