import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Province, crop and language chosen by the farmer (stored on the device).
class PreferencesService extends GetxService {
  PreferencesService._(this._prefs);
  final SharedPreferences _prefs;

  static Future<PreferencesService> create() async => PreferencesService._(await SharedPreferences.getInstance());

  static const String _province = 'province_id';
  static const String _crop = 'crop';
  static const String _lang = 'lang';

  String? get provinceId => _prefs.getString(_province);
  String get crop => _prefs.getString(_crop) ?? 'rice';
  bool get hasSetup => provinceId != null;

  Locale get locale => (_prefs.getString(_lang) ?? 'km') == 'km' ? const Locale('km', 'KH') : const Locale('en', 'US');

  Future<void> saveSetup(String provinceId, String crop) async {
    await _prefs.setString(_province, provinceId);
    await _prefs.setString(_crop, crop);
  }

  Future<void> clearSetup() async {
    await _prefs.remove(_province);
  }

  Future<void> setKhmer(bool khmer) async => _prefs.setString(_lang, khmer ? 'km' : 'en');
}
