import 'package:get/get.dart';

import '../controllers/main_app/chat_controller.dart';
import '../controllers/main_app/main_app_controller.dart';
import '../controllers/onboarding/onboarding_controller.dart';
import '../controllers/report/report_controller.dart';
import '../controllers/splash/splash_controller.dart';
import '../screens/main_app/main_app_screen.dart';
import '../screens/onboarding/onboarding_screen.dart';
import '../screens/report/report_screen.dart';
import '../screens/splash/splash_screen.dart';
import 'app_routes.dart';

class AppPages {
  static final List<GetPage<dynamic>> pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      // put (not lazyPut): the screen never reads `controller`, but onReady must run to navigate away.
      binding: BindingsBuilder(() => Get.put<SplashController>(SplashController())),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingScreen(),
      binding: BindingsBuilder(() => Get.lazyPut<OnboardingController>(() => OnboardingController())),
    ),
    GetPage(
      name: AppRoutes.main,
      page: () => const MainAppScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MainAppController>(() => MainAppController());
        Get.lazyPut<ChatController>(() => ChatController());
      }),
    ),
    GetPage(
      name: AppRoutes.report,
      page: () => const ReportScreen(),
      binding: BindingsBuilder(() => Get.lazyPut<ReportController>(() => ReportController())),
    ),
  ];
}
