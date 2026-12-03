import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'constants/app_colors.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'services/preferences_service.dart';
import 'translations/app_translations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await PreferencesService.create();
  Get.put<PreferencesService>(prefs, permanent: true);
  runApp(const FarmGuardApp());
}

class FarmGuardApp extends StatelessWidget {
  const FarmGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    final prefs = Get.find<PreferencesService>();
    return GetMaterialApp(
      title: 'FarmGuard KH',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.deep, primary: AppColors.deep),
        scaffoldBackgroundColor: Colors.white,
        textTheme: GoogleFonts.kantumruyProTextTheme(),
      ),
      translations: AppTranslations(),
      locale: prefs.locale,
      fallbackLocale: AppTranslations.enLocale,
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
    );
  }
}
