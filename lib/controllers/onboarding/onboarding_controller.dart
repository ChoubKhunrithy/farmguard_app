import 'package:get/get.dart';

import '../../routes/app_routes.dart';
import '../../services/preferences_service.dart';

class OnboardingController extends GetxController {
  final RxnString provinceId = RxnString();
  final RxString crop = 'rice'.obs;

  bool get canContinue => provinceId.value != null;

  Future<void> save() async {
    final id = provinceId.value;
    if (id == null) return;
    await Get.find<PreferencesService>().saveSetup(id, crop.value);
    Get.offAllNamed(AppRoutes.main);
  }
}
