import 'package:get/get.dart';

import '../../routes/app_routes.dart';
import '../../services/preferences_service.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    final prefs = Get.find<PreferencesService>();
    Get.offAllNamed(prefs.hasSetup ? AppRoutes.main : AppRoutes.onboarding);
  }
}
