import 'package:get/get.dart';

import '../../constants/provinces.dart';
import '../../core/api/services/base_api_service.dart';
import '../../data/models/risk_model.dart';
import '../../data/repositories/risk_repository.dart';
import '../../routes/app_routes.dart';
import '../../services/preferences_service.dart';

class MainAppController extends GetxController {
  final RiskRepository _repo = RiskRepository();
  final PreferencesService _prefs = Get.find<PreferencesService>();

  final RxInt tab = 0.obs;
  final Rxn<RiskModel> risk = Rxn<RiskModel>();
  final RxList<RiskModel> alerts = <RiskModel>[].obs;
  final RxBool loading = false.obs;
  final RxString error = ''.obs;

  String get provinceId => _prefs.provinceId ?? 'kampong-cham';
  String get crop => _prefs.crop;
  String get provinceName => provinceNamesKm[provinceId] ?? provinceId;
  String get cropName => cropNamesKm[crop] ?? crop;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    loading.value = true;
    error.value = '';
    try {
      risk.value = await _repo.forProvince(provinceId, crop);
      final all = await _repo.all(crop);
      const order = {'high': 0, 'medium': 1, 'low': 2};
      final list = all.where((r) => r.level != 'low').toList()
        ..sort((a, b) => (order[a.level] ?? 3).compareTo(order[b.level] ?? 3));
      alerts.assignAll(list);
    } on ApiException catch (e) {
      error.value = e.message;
    } finally {
      loading.value = false;
    }
  }

  Future<void> changeLocation() async {
    await _prefs.clearSetup();
    Get.offAllNamed(AppRoutes.onboarding);
  }
}
