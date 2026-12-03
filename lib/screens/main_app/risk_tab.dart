import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../controllers/main_app/main_app_controller.dart';
import '../../widgets/card_box.dart';
import '../../widgets/level_chip.dart';

class RiskTab extends StatelessWidget {
  const RiskTab({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<MainAppController>();
    return Obx(() {
      if (c.loading.value && c.risk.value == null) return const Center(child: CircularProgressIndicator());
      if (c.error.value.isNotEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(c.error.value, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.red)),
              const SizedBox(height: 12),
              FilledButton(onPressed: c.load, child: Text('retry'.tr)),
            ]),
          ),
        );
      }
      final r = c.risk.value;
      if (r == null) return const SizedBox.shrink();
      return ListView(padding: const EdgeInsets.all(16), children: [
        CardBox(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(r.provinceKm, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
              LevelChip(level: r.level),
            ]),
            const SizedBox(height: 12),
            _Metric(label: 'rain_3d'.tr, value: r.rain3dMm == null ? '-' : '${r.rain3dMm!.round()} mm'),
            _Metric(label: 'rain_7d'.tr, value: r.rain7dMm == null ? '-' : '${r.rain7dMm!.round()} mm'),
            _Metric(label: 'river'.tr, value: r.riverTrendKm),
            _Metric(label: 'confidence'.tr, value: r.confidenceKm),
            _Metric(label: 'drought'.tr, value: r.droughtLevelKm),
          ]),
        ),
        const SizedBox(height: 12),
        CardBox(color: Colors.white, child: Text(r.adviceKm, style: const TextStyle(fontSize: 16))),
        if (r.droughtAdviceKm.isNotEmpty) ...[
          const SizedBox(height: 12),
          CardBox(color: Colors.white, child: Text(r.droughtAdviceKm)),
        ],
        const SizedBox(height: 12),
        Text('estimate_note'.tr, style: const TextStyle(fontSize: 12, color: AppColors.mute)),
        for (final a in r.attribution) Text(a, style: const TextStyle(fontSize: 11, color: AppColors.mute)),
      ]);
    });
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(children: [
        Expanded(child: Text(label, style: const TextStyle(color: AppColors.mute))),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ]),
    );
  }
}
