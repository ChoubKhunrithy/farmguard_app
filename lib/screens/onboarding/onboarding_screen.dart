import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../constants/provinces.dart';
import '../../controllers/onboarding/onboarding_controller.dart';

class OnboardingScreen extends GetView<OnboardingController> {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 16),
            const CircleAvatar(radius: 36, backgroundColor: AppColors.deep, child: Icon(Icons.water_drop, color: Colors.white, size: 36)),
            const SizedBox(height: 20),
            Text('welcome'.tr,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold, color: AppColors.deep)),
            const SizedBox(height: 8),
            Text('welcome_sub'.tr),
            const SizedBox(height: 28),
            Text('choose_province'.tr, style: titleStyle),
            const SizedBox(height: 12),
            Obx(() => Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final e in provinceNamesKm.entries)
                    ChoiceChip(
                      label: Text(e.value),
                      selected: controller.provinceId.value == e.key,
                      onSelected: (_) => controller.provinceId.value = e.key,
                    ),
                ])),
            const SizedBox(height: 24),
            Text('choose_crop'.tr, style: titleStyle),
            const SizedBox(height: 12),
            Obx(() => Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final e in cropNamesKm.entries)
                    ChoiceChip(
                      label: Text(e.value),
                      selected: controller.crop.value == e.key,
                      onSelected: (_) => controller.crop.value = e.key,
                    ),
                ])),
            const SizedBox(height: 36),
            Obx(() => FilledButton(
                  onPressed: controller.provinceId.value == null ? null : controller.save,
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                  child: Text('continue'.tr, style: const TextStyle(fontSize: 18)),
                )),
          ],
        ),
      ),
    );
  }
}
