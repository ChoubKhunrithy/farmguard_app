import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'translations_en.dart';
import 'translations_km.dart';

class AppTranslations extends Translations {
  static const Locale enLocale = Locale('en', 'US');
  static const Locale kmLocale = Locale('km', 'KH');

  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': translationsEn,
        'km_KH': translationsKm,
      };
}
