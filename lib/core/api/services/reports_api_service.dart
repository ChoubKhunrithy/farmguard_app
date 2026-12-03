import 'base_api_service.dart';

class ReportsApiService extends BaseApiService {
  /// kind: flood | dry_spell | crop_damage, severity: 1..3 (note max 280 chars).
  Future<void> submit({
    required String provinceId,
    required String kind,
    required int severity,
    required String note,
  }) =>
      request(
        (dio) => dio.post('/reports', data: {
          'province_id': provinceId,
          'kind': kind,
          'severity': severity,
          'note': note,
        }),
        (_) {},
      );
}
