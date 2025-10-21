import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../services/localization_service.dart';
import '../../theme/app_theme.dart';

class ProfileController extends GetxController {
  // final StorageService _storageService = Get.find<StorageService>();
  
  // 用户信息
  final RxMap<String, dynamic> userInfo = <String, dynamic>{}.obs;
  
  @override
  void onInit() {
    super.onInit();
    loadUserInfo();
  }
  
  // 加载用户信息
  void loadUserInfo() {
    // final info = _storageService.getUserInfo();
    // if (info != null) {
    //   userInfo.value = info;
    // } else {
      userInfo.value = {
        'username': 'admin',
        'nickname': '股票投资者',
      };
    // }
  }
  
  // 编辑个人资料
  void editProfile() {
    Get.dialog(
      AlertDialog(
        title: const Text('编辑资料'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: '昵称',
                border: OutlineInputBorder(),
              ),
              controller: TextEditingController(text: userInfo['nickname']),
              onChanged: (value) {
                userInfo['nickname'] = value;
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              // _storageService.saveUserInfo(userInfo);
              Get.back();
              Get.snackbar('成功', '资料已更新');
            },
            child: const Text('保存'),
          ),
        ],
      ),
    );
  }
  
  // 查看资产
  void viewAssets() {
    Get.snackbar('提示', '资产详情功能开发中');
  }
  
  // 查看交易记录
  void viewTradeHistory() {
    Get.snackbar('提示', '交易记录功能开发中');
  }
  
  // 查看持仓明细
  void viewPositions() {
    Get.snackbar('提示', '持仓明细功能开发中');
  }
  
  // 主题设置
  void changeTheme() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('select_theme'.tr, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ListTile(
              title: Text('light_theme'.tr),
              leading: const Icon(Icons.light_mode),
              onTap: () {
                _changeTheme('light');
                Get.back();
              },
            ),
            ListTile(
              title: Text('dark_theme'.tr),
              leading: const Icon(Icons.dark_mode),
              onTap: () {
                _changeTheme('dark');
                Get.back();
              },
            ),
            ListTile(
              title: Text('system_theme'.tr),
              leading: const Icon(Icons.settings),
              onTap: () {
                _changeTheme('system');
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }
  
  void _changeTheme(String theme) {
    AppTheme.setThemeMode(theme);
    Get.snackbar('success'.tr, 'theme_changed'.tr);
  }
  
  // 通知设置
  void notificationSettings() {
    Get.snackbar('提示', '通知设置功能开发中');
  }
  
  // 语言设置
  void languageSettings() {
    final localizationService = Get.find<LocalizationService>();
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('language_settings'.tr, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ListTile(
              title: Text('chinese'.tr),
              leading: const Icon(Icons.language),
              onTap: () {
                localizationService.changeLanguage('zh_CN');
                Get.back();
              },
            ),
            ListTile(
              title: Text('english'.tr),
              leading: const Icon(Icons.language),
              onTap: () {
                localizationService.changeLanguage('en_US');
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }
  
  // 使用帮助
  void showHelp() {
    Get.dialog(
      AlertDialog(
        title: const Text('使用帮助'),
        content: const Text('这里是使用帮助内容，包括功能介绍、操作指南等。'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('关闭'),
          ),
        ],
      ),
    );
  }
  
  // 意见反馈
  void feedback() {
    Get.dialog(
      AlertDialog(
        title: const Text('意见反馈'),
        content: const Text('感谢您的反馈，我们会认真考虑您的建议！'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('关闭'),
          ),
        ],
      ),
    );
  }
  
  // 关于我们
  void aboutUs() {
    Get.dialog(
      AlertDialog(
        title: const Text('关于我们'),
        content: const Text('股票助手 v1.0.0\n专业的股票投资工具\n\n© 2024 股票助手团队'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('关闭'),
          ),
        ],
      ),
    );
  }
  
  // 设置
  void openSettings() {
    Get.snackbar('提示', '设置功能开发中');
  }
  
  // 退出登录
  void logout() {
    Get.dialog(
      AlertDialog(
        title: const Text('确认退出'),
        content: const Text('确定要退出登录吗？'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              // _storageService.clearUserData();
              Get.offAllNamed('/login');
            },
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }
}
