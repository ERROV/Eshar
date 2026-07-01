/// User answers collected through the Router Advisor questionnaire.
class AdvisorAnswers {
  final HomeSize homeSize;
  final int deviceCount;
  final UsageProfile usageProfile;
  final BudgetRange budget;
  final bool needsMesh;
  final bool hasDeadZones;
  final int wallThickness; // 1=thin, 2=medium, 3=thick
  final bool gamingPriority;
  final bool smartHomeHeavy;

  const AdvisorAnswers({
    required this.homeSize,
    required this.deviceCount,
    required this.usageProfile,
    required this.budget,
    required this.needsMesh,
    required this.hasDeadZones,
    required this.wallThickness,
    required this.gamingPriority,
    required this.smartHomeHeavy,
  });

  Map<String, dynamic> toJson() => {
        'homeSize': homeSize.name,
        'deviceCount': deviceCount,
        'usageProfile': usageProfile.name,
        'budget': budget.name,
        'needsMesh': needsMesh,
        'hasDeadZones': hasDeadZones,
        'wallThickness': wallThickness,
        'gamingPriority': gamingPriority,
        'smartHomeHeavy': smartHomeHeavy,
      };

  factory AdvisorAnswers.fromJson(Map<String, dynamic> json) => AdvisorAnswers(
        homeSize: HomeSize.values.byName(json['homeSize'] as String),
        deviceCount: json['deviceCount'] as int,
        usageProfile: UsageProfile.values.byName(json['usageProfile'] as String),
        budget: BudgetRange.values.byName(json['budget'] as String),
        needsMesh: json['needsMesh'] as bool,
        hasDeadZones: json['hasDeadZones'] as bool,
        wallThickness: json['wallThickness'] as int,
        gamingPriority: json['gamingPriority'] as bool,
        smartHomeHeavy: json['smartHomeHeavy'] as bool,
      );
}

enum HomeSize {
  small, // < 1000 sqft
  medium, // 1000–2000 sqft
  large, // 2000–3500 sqft
  veryLarge; // 3500+ sqft

  String get label => switch (this) {
        HomeSize.small => 'Small (< 1,000 sq ft)',
        HomeSize.medium => 'Medium (1,000–2,000 sq ft)',
        HomeSize.large => 'Large (2,000–3,500 sq ft)',
        HomeSize.veryLarge => 'Very Large (3,500+ sq ft)',
      };
}

enum UsageProfile {
  basic, // Browsing, email, social
  moderate, // Streaming, video calls
  heavy, // 4K streaming, large downloads
  extreme; // Gaming, 8K, multiple streams

  String get label => switch (this) {
        UsageProfile.basic => 'Basic (Browsing, Email)',
        UsageProfile.moderate => 'Moderate (Streaming, Video Calls)',
        UsageProfile.heavy => 'Heavy (4K, Large Downloads)',
        UsageProfile.extreme => 'Extreme (Gaming, 8K, Multi-stream)',
      };
}

enum BudgetRange {
  budget, // < $100
  mid, // $100–200
  premium, // $200–400
  noLimit; // $400+

  String get label => switch (this) {
        BudgetRange.budget => 'Budget (< \$100)',
        BudgetRange.mid => 'Mid-range (\$100–\$200)',
        BudgetRange.premium => 'Premium (\$200–\$400)',
        BudgetRange.noLimit => 'No Limit (\$400+)',
      };
}
