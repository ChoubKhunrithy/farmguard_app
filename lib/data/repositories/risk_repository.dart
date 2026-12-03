import '../../core/api/services/risk_api_service.dart';
import '../models/risk_model.dart';

/// Single place the controllers use to read risk data (swap in caching/offline later).
class RiskRepository {
  RiskRepository({RiskApiService? api}) : _api = api ?? RiskApiService();
  final RiskApiService _api;

  Future<RiskModel> forProvince(String provinceId, String crop) => _api.one(provinceId, crop);

  Future<List<RiskModel>> all(String crop) => _api.all(crop);
}
