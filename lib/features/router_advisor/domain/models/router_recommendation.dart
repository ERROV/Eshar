/// A recommended router based on the user's needs.
class RouterRecommendation {
  final String name;
  final String brand;
  final String model;
  final double priceUsd;
  final WifiStandard wifiStandard;
  final bool isMesh;
  final int meshNodes;
  final int maxCoverageSqFt;
  final int maxDevices;
  final List<String> pros;
  final List<String> cons;
  final String imageUrl;
  final String buyLink;
  final int score; // 0–100 match score

  const RouterRecommendation({
    required this.name,
    required this.brand,
    required this.model,
    required this.priceUsd,
    required this.wifiStandard,
    required this.isMesh,
    required this.meshNodes,
    required this.maxCoverageSqFt,
    required this.maxDevices,
    required this.pros,
    required this.cons,
    this.imageUrl = '',
    this.buyLink = '',
    required this.score,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'brand': brand,
        'model': model,
        'priceUsd': priceUsd,
        'wifiStandard': wifiStandard.name,
        'isMesh': isMesh,
        'meshNodes': meshNodes,
        'maxCoverageSqFt': maxCoverageSqFt,
        'maxDevices': maxDevices,
        'pros': pros,
        'cons': cons,
        'imageUrl': imageUrl,
        'buyLink': buyLink,
        'score': score,
      };

  factory RouterRecommendation.fromJson(Map<String, dynamic> json) =>
      RouterRecommendation(
        name: json['name'] as String,
        brand: json['brand'] as String,
        model: json['model'] as String,
        priceUsd: (json['priceUsd'] as num).toDouble(),
        wifiStandard: WifiStandard.values.byName(json['wifiStandard'] as String),
        isMesh: json['isMesh'] as bool,
        meshNodes: json['meshNodes'] as int,
        maxCoverageSqFt: json['maxCoverageSqFt'] as int,
        maxDevices: json['maxDevices'] as int,
        pros: (json['pros'] as List).cast<String>(),
        cons: (json['cons'] as List).cast<String>(),
        imageUrl: json['imageUrl'] as String? ?? '',
        buyLink: json['buyLink'] as String? ?? '',
        score: json['score'] as int,
      );
}

enum WifiStandard {
  wifi5, // 802.11ac
  wifi6, // 802.11ax
  wifi6e, // 802.11ax 6GHz
  wifi7; // 802.11be

  String get label => switch (this) {
        WifiStandard.wifi5 => 'Wi-Fi 5 (802.11ac)',
        WifiStandard.wifi6 => 'Wi-Fi 6 (802.11ax)',
        WifiStandard.wifi6e => 'Wi-Fi 6E',
        WifiStandard.wifi7 => 'Wi-Fi 7 (802.11be)',
      };
}
