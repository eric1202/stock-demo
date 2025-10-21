import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'main_controller.dart';

class MainPage extends GetView<MainController> {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => IndexedStack(
        index: controller.currentIndex.value,
        children: controller.pages,
      )),
      bottomNavigationBar: Obx(() => BottomNavigationBar(
        currentIndex: controller.currentIndex.value,
        onTap: controller.changeTab,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Get.theme.primaryColor,
        unselectedItemColor: Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.trending_up),
            label: 'market'.tr,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.star),
            label: 'portfolio'.tr,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.account_balance),
            label: 'trading'.tr,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.newspaper),
            label: 'news'.tr,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person),
            label: 'profile'.tr,
          ),
        ],
      )),
    );
  }
}
