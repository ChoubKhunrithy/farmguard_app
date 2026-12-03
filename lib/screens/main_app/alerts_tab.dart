import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/main_app/main_app_controller.dart';
import '../../widgets/card_box.dart';
import '../../widgets/level_chip.dart';

class AlertsTab extends StatelessWidget {
  const AlertsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<MainAppController>();
    return Obx(() {
      if (c.loading.value && c.alerts.isEmpty) return const Center(child: CircularProgressIndicator());
      if (c.alerts.isEmpty) return Center(child: Text('no_alerts'.tr));
      return ListView(padding: const EdgeInsets.all(16), children: [
        for (final r in c.alerts)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: CardBox(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(child: Text(r.provinceKm, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                  LevelChip(level: r.level),
                ]),
                const SizedBox(height: 8),
                Text(r.adviceKm),
              ]),
            ),
          ),
      ]);
    });
  }
}
