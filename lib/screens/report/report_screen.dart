import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../controllers/report/report_controller.dart';

class ReportScreen extends GetView<ReportController> {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const kinds = ['flood', 'dry_spell', 'crop_damage'];
    return Scaffold(
      appBar: AppBar(title: Text('report_title'.tr), backgroundColor: AppColors.deep, foregroundColor: Colors.white),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Text('report_kind'.tr, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Obx(() => Wrap(spacing: 8, children: [
              for (final k in kinds)
                ChoiceChip(
                  label: Text('kind_$k'.tr),
                  selected: controller.kind.value == k,
                  onSelected: (_) => controller.kind.value = k,
                ),
            ])),
        const SizedBox(height: 20),
        Text('severity'.tr, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Obx(() => SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 1, label: Text('1')),
                ButtonSegment(value: 2, label: Text('2')),
                ButtonSegment(value: 3, label: Text('3')),
              ],
              selected: {controller.severity.value},
              onSelectionChanged: (s) => controller.severity.value = s.first,
            )),
        const SizedBox(height: 20),
        TextField(
          controller: controller.note,
          maxLength: 280,
          maxLines: 4,
          decoration: InputDecoration(labelText: 'note'.tr, border: const OutlineInputBorder()),
        ),
        Obx(() => controller.error.value.isEmpty
            ? const SizedBox.shrink()
            : Text(controller.error.value, style: const TextStyle(color: AppColors.red))),
        const SizedBox(height: 16),
        Obx(() => FilledButton(
              onPressed: controller.submitting.value ? null : controller.submit,
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
              child: controller.submitting.value
                  ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : Text('submit'.tr),
            )),
      ]),
    );
  }
}
