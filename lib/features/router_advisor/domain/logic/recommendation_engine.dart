import '../models/advisor_answers.dart';
import '../models/router_recommendation.dart';

/// Rule-based recommendation engine that scores routers against user needs.
class RecommendationEngine {
  RecommendationEngine._();

  /// The curated database of routers to recommend from.
  static const List<RouterRecommendation> _routerDatabase = [
    RouterRecommendation(
      name: 'TP-Link Archer AX55',
      brand: 'TP-Link',
      model: 'AX55',
      priceUsd: 99.99,
      wifiStandard: WifiStandard.wifi6,
      isMesh: false,
      meshNodes: 0,
      maxCoverageSqFt: 2200,
      maxDevices: 30,
      pros: ['Great value', 'Easy setup', 'Wi-Fi 6 support'],
      cons: ['No 2.5G port', 'Average range for thick walls'],
      score: 0,
    ),
    RouterRecommendation(
      name: 'ASUS RT-AX86U Pro',
      brand: 'ASUS',
      model: 'RT-AX86U Pro',
      priceUsd: 249.99,
      wifiStandard: WifiStandard.wifi6,
      isMesh: false,
      meshNodes: 0,
      maxCoverageSqFt: 3000,
      maxDevices: 50,
      pros: [
        'Excellent gaming performance',
        '2.5G port',
        'Great range',
        'AiMesh compatible'
      ],
      cons: ['Premium price', 'Large footprint'],
      score: 0,
    ),
    RouterRecommendation(
      name: 'Eero Pro 6E (3-pack)',
      brand: 'Eero',
      model: 'Pro 6E',
      priceUsd: 399.99,
      wifiStandard: WifiStandard.wifi6e,
      isMesh: true,
      meshNodes: 3,
      maxCoverageSqFt: 6000,
      maxDevices: 75,
      pros: ['True mesh', '6 GHz band', 'Dead zone elimination', 'Easy app'],
      cons: ['Subscription for advanced features', 'Expensive'],
      score: 0,
    ),
    RouterRecommendation(
      name: 'Netgear Orbi RBKE963',
      brand: 'Netgear',
      model: 'RBKE963',
      priceUsd: 599.99,
      wifiStandard: WifiStandard.wifi6e,
      isMesh: true,
      meshNodes: 3,
      maxCoverageSqFt: 9000,
      maxDevices: 200,
      pros: ['Massive coverage', 'Quad-band', '200+ devices', '10G port'],
      cons: ['Very expensive', 'Overkill for small homes'],
      score: 0,
    ),
    RouterRecommendation(
      name: 'TP-Link Deco XE75 (2-pack)',
      brand: 'TP-Link',
      model: 'Deco XE75',
      priceUsd: 299.99,
      wifiStandard: WifiStandard.wifi6e,
      isMesh: true,
      meshNodes: 2,
      maxCoverageSqFt: 5500,
      maxDevices: 200,
      pros: ['Wi-Fi 6E mesh', 'Great value for mesh', '200 device support'],
      cons: ['No web interface', 'Limited advanced settings'],
      score: 0,
    ),
    RouterRecommendation(
      name: 'TP-Link Archer AX73',
      brand: 'TP-Link',
      model: 'AX73',
      priceUsd: 149.99,
      wifiStandard: WifiStandard.wifi6,
      isMesh: false,
      meshNodes: 0,
      maxCoverageSqFt: 2500,
      maxDevices: 40,
      pros: ['Good mid-range option', 'USB 3.0', 'Dual-band Wi-Fi 6'],
      cons: ['No multi-gig port', 'Average 5 GHz range'],
      score: 0,
    ),
    RouterRecommendation(
      name: 'ASUS ZenWiFi XT9',
      brand: 'ASUS',
      model: 'ZenWiFi XT9',
      priceUsd: 449.99,
      wifiStandard: WifiStandard.wifi6e,
      isMesh: true,
      meshNodes: 2,
      maxCoverageSqFt: 6000,
      maxDevices: 90,
      pros: ['Tri-band mesh', 'AiMesh ecosystem', '2.5G WAN'],
      cons: ['Setup complexity', 'Premium price'],
      score: 0,
    ),
    RouterRecommendation(
      name: 'Google Nest WiFi Pro',
      brand: 'Google',
      model: 'Nest WiFi Pro',
      priceUsd: 199.99,
      wifiStandard: WifiStandard.wifi6e,
      isMesh: true,
      meshNodes: 1,
      maxCoverageSqFt: 2200,
      maxDevices: 100,
      pros: ['Thread/Matter support', 'Clean design', 'Google Home integration'],
      cons: ['Limited advanced settings', 'No USB port'],
      score: 0,
    ),
    RouterRecommendation(
      name: 'TP-Link Archer BE9300',
      brand: 'TP-Link',
      model: 'BE9300',
      priceUsd: 449.99,
      wifiStandard: WifiStandard.wifi7,
      isMesh: false,
      meshNodes: 0,
      maxCoverageSqFt: 3000,
      maxDevices: 100,
      pros: ['Wi-Fi 7 future-proof', '10G port', '320 MHz channels'],
      cons: ['Few Wi-Fi 7 devices exist yet', 'Expensive for current needs'],
      score: 0,
    ),
    RouterRecommendation(
      name: 'Linksys Hydra Pro 6E',
      brand: 'Linksys',
      model: 'Hydra Pro 6E',
      priceUsd: 179.99,
      wifiStandard: WifiStandard.wifi6e,
      isMesh: false,
      meshNodes: 0,
      maxCoverageSqFt: 2700,
      maxDevices: 55,
      pros: ['Affordable 6E', 'Good range', 'Easy setup'],
      cons: ['Limited parental controls', 'No link aggregation'],
      score: 0,
    ),
  ];

  /// Score and rank routers based on user answers.
  static List<RouterRecommendation> recommend(AdvisorAnswers answers) {
    final scored = _routerDatabase.map((router) {
      final score = _scoreRouter(router, answers);
      return RouterRecommendation(
        name: router.name,
        brand: router.brand,
        model: router.model,
        priceUsd: router.priceUsd,
        wifiStandard: router.wifiStandard,
        isMesh: router.isMesh,
        meshNodes: router.meshNodes,
        maxCoverageSqFt: router.maxCoverageSqFt,
        maxDevices: router.maxDevices,
        pros: router.pros,
        cons: router.cons,
        imageUrl: router.imageUrl,
        buyLink: router.buyLink,
        score: score,
      );
    }).toList();

    scored.sort((a, b) => b.score.compareTo(a.score));
    return scored.take(5).toList();
  }

  static int _scoreRouter(RouterRecommendation router, AdvisorAnswers a) {
    int score = 50; // Base score

    // Coverage match
    final neededSqFt = switch (a.homeSize) {
      HomeSize.small => 1000,
      HomeSize.medium => 2000,
      HomeSize.large => 3500,
      HomeSize.veryLarge => 5000,
    };

    if (router.maxCoverageSqFt >= neededSqFt) {
      score += 15;
    } else if (router.maxCoverageSqFt >= neededSqFt * 0.8) {
      score += 5;
    } else {
      score -= 15;
    }

    // Device count
    if (router.maxDevices >= a.deviceCount) {
      score += 10;
    } else {
      score -= (a.deviceCount - router.maxDevices) ~/ 5;
    }

    // Mesh preference
    if (a.needsMesh || a.hasDeadZones) {
      if (router.isMesh) {
        score += 15;
      } else {
        score -= 20;
      }
    } else if (a.homeSize == HomeSize.small || a.homeSize == HomeSize.medium) {
      if (!router.isMesh) score += 5; // Single router preferred for small homes
    }

    // Wall thickness penalty for non-mesh
    if (a.wallThickness >= 3 && !router.isMesh) {
      score -= 10;
    }

    // Usage profile → Wi-Fi standard
    switch (a.usageProfile) {
      case UsageProfile.basic:
        if (router.wifiStandard == WifiStandard.wifi5 ||
            router.wifiStandard == WifiStandard.wifi6) {
          score += 5;
        }
      case UsageProfile.moderate:
        if (router.wifiStandard == WifiStandard.wifi6) score += 10;
      case UsageProfile.heavy:
        if (router.wifiStandard == WifiStandard.wifi6e ||
            router.wifiStandard == WifiStandard.wifi7) {
          score += 15;
        }
      case UsageProfile.extreme:
        if (router.wifiStandard == WifiStandard.wifi7) {
          score += 20;
        } else if (router.wifiStandard == WifiStandard.wifi6e) {
          score += 10;
        }
    }

    // Gaming priority
    if (a.gamingPriority) {
      // Routers with low latency features score higher
      if (router.name.contains('Gaming') ||
          router.name.contains('AX86') ||
          router.wifiStandard.index >= WifiStandard.wifi6e.index) {
        score += 10;
      }
    }

    // Budget fit
    switch (a.budget) {
      case BudgetRange.budget:
        if (router.priceUsd <= 100) score += 15;
        if (router.priceUsd > 200) score -= 20;
      case BudgetRange.mid:
        if (router.priceUsd >= 100 && router.priceUsd <= 200) score += 10;
        if (router.priceUsd > 400) score -= 15;
      case BudgetRange.premium:
        if (router.priceUsd >= 200 && router.priceUsd <= 400) score += 10;
      case BudgetRange.noLimit:
        // No penalty for price
        break;
    }

    // Smart home heavy → more device support preferred
    if (a.smartHomeHeavy && router.maxDevices >= 50) {
      score += 10;
    }

    return score.clamp(0, 100);
  }
}
