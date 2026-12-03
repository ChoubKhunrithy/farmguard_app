import '../../../data/models/risk_model.dart';
import 'base_api_service.dart';

class RiskApiService extends BaseApiService {
  Future<RiskModel> one(String provinceId, String crop) => request(
        (dio) => dio.get('/risk/$provinceId', queryParameters: {'crop': crop}),
        (data) => RiskModel.fromJson(data as Map<String, dynamic>),
      );

  Future<List<RiskModel>> all(String crop) => request(
        (dio) => dio.get('/risk', queryParameters: {'crop': crop}),
        (data) => ((data as Map<String, dynamic>)['items'] as List)
            .map((e) => RiskModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}
