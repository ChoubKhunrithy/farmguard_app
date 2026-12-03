import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../controllers/main_app/main_app_controller.dart';
import '../../routes/app_routes.dart';
import 'alerts_tab.dart';
import 'assistant_tab.dart';
import 'risk_tab.dart';

class MainAppScreen extends GetView<MainAppController> {
  const MainAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.deep,
        foregroundColor: Colors.white,
        title: Text('${controller.provinceName} · ${controller.cropName}'),
        actions: [
          IconButton(onPressed: () => Get.toNamed(AppRoutes.report), icon: const Icon(Icons.campaign_outlined)),
          IconButton(onPressed: controller.load, icon: const Icon(Icons.refresh)),
          PopupMenuButton<String>(
            onSelected: (_) => controller.changeLocation(),
            itemBuilder: (_) => [PopupMenuItem(value: 'change', child: Text('change_location'.tr))],
          ),
        ],
      ),
      body: Obx(() => IndexedStack(index: controller.tab.value, children: const [RiskTab(), AlertsTab(), AssistantTab()])),
      bottomNavigationBar: Obx(() => NavigationBar(
            selectedIndex: controller.tab.value,
            onDestinationSelected: (i) => controller.tab.value = i,
            destinations: [
              NavigationDestination(icon: const Icon(Icons.map_outlined), selectedIcon: const Icon(Icons.map), label: 'tab_risk'.tr),
              NavigationDestination(
                  icon: const Icon(Icons.notifications_outlined), selectedIcon: const Icon(Icons.notifications), label: 'tab_alerts'.tr),
              NavigationDestination(
                  icon: const Icon(Icons.chat_bubble_outline), selectedIcon: const Icon(Icons.chat_bubble), label: 'tab_assistant'.tr),
            ],
          )),
    );
  }
}
