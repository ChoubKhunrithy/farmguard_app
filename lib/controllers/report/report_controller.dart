import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/api/services/base_api_service.dart';
import '../../core/api/services/reports_api_service.dart';
import '../../services/preferences_service.dart';

class ReportController extends GetxController {
  final ReportsApiService _api = ReportsApiService();
  final PreferencesService _prefs = Get.find<PreferencesService>();

  final RxString kind = 'flood'.obs;
  final RxInt severity = 1.obs;
  final RxBool submitting = false.obs;
  final RxString error = ''.obs;
  final TextEditingController note = TextEditingController();

  Future<void> submit() async {
    final text = note.text.trim();
    if (text.isEmpty || text.length > 280) {
      error.value = '1-280';
      return;
    }
    submitting.value = true;
    error.value = '';
    try {
      await _api.submit(
        provinceId: _prefs.provinceId ?? 'kampong-cham',
        kind: kind.value,
        severity: severity.value,
        note: text,
      );
      Get.back();
      Get.snackbar('FarmGuard KH', 'report_thanks'.tr);
    } on ApiException catch (e) {
      error.value = e.message;
    } finally {
      submitting.value = false;
    }
  }

  @override
  void onClose() {
    note.dispose();
    super.onClose();
  }
}
