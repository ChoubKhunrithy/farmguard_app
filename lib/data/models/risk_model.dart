class RiskModel {
  RiskModel({
    required this.provinceId,
    required this.provinceKm,
    required this.level,
    required this.levelKm,
    required this.rain3dMm,
    required this.rain7dMm,
    required this.riverTrendKm,
    required this.confidenceKm,
    required this.adviceKm,
    required this.droughtLevelKm,
    required this.droughtAdviceKm,
    required this.updatedAt,
    required this.attribution,
  });

  final String provinceId;
  final String provinceKm;
  final String level; // low | medium | high
  final String levelKm;
  final double? rain3dMm;
  final double? rain7dMm;
  final String riverTrendKm;
  final String confidenceKm;
  final String adviceKm;
  final String droughtLevelKm;
  final String droughtAdviceKm;
  final String updatedAt;
  final List<String> attribution;

  factory RiskModel.fromJson(Map<String, dynamic> j) {
    final drought = (j['drought'] as Map?) ?? const {};
    return RiskModel(
      provinceId: j['province_id'] as String,
      provinceKm: j['province_km'] as String,
      level: j['level'] as String,
      levelKm: j['level_km'] as String,
      rain3dMm: (j['rain_3d_mm'] as num?)?.toDouble(),
      rain7dMm: (j['rain_7d_mm'] as num?)?.toDouble(),
      riverTrendKm: j['river_trend_km'] as String,
      confidenceKm: j['confidence_km'] as String,
      adviceKm: j['advice_km'] as String,
      droughtLevelKm: (drought['level_km'] as String?) ?? '-',
      droughtAdviceKm: (drought['advice_km'] as String?) ?? '',
      updatedAt: j['updated_at'] as String,
      attribution: ((j['attribution'] as List?) ?? const []).map((e) => e.toString()).toList(),
    );
  }
}
