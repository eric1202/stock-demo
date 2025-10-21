import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'profile_controller.dart';

class ProfilePage extends GetView<ProfileController> {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('profile'.tr),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: controller.openSettings,
          ),
        ],
      ),
      body: Obx(() => SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildUserInfo(),
            const SizedBox(height: 24),
            _buildMenuSection(),
            const SizedBox(height: 24),
            _buildLogoutButton(),
          ],
        ),
      )),
    );
  }
  
  Widget _buildUserInfo() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Get.theme.primaryColor,
              child: Text(
                controller.userInfo['nickname']?.substring(0, 1) ?? 'U',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.userInfo['nickname'] ?? '用户',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    controller.userInfo['username'] ?? '',
                    style: TextStyle(
                      color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: controller.editProfile,
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildMenuSection() {
    return Column(
      children: [
        _buildMenuGroup('账户管理', [
          _buildMenuItem('我的资产', Icons.account_balance_wallet, controller.viewAssets),
          _buildMenuItem('交易记录', Icons.history, controller.viewTradeHistory),
          _buildMenuItem('持仓明细', Icons.pie_chart, controller.viewPositions),
        ]),
        const SizedBox(height: 16),
        _buildMenuGroup('应用设置', [
          _buildMenuItem('主题设置', Icons.palette, controller.changeTheme),
          _buildMenuItem('通知设置', Icons.notifications, controller.notificationSettings),
          _buildMenuItem('语言设置', Icons.language, controller.languageSettings),
        ]),
        const SizedBox(height: 16),
        _buildMenuGroup('帮助支持', [
          _buildMenuItem('使用帮助', Icons.help, controller.showHelp),
          _buildMenuItem('意见反馈', Icons.feedback, controller.feedback),
          _buildMenuItem('关于我们', Icons.info, controller.aboutUs),
        ]),
      ],
    );
  }
  
  Widget _buildMenuGroup(String title, List<Widget> items) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ...items,
        ],
      ),
    );
  }
  
  Widget _buildMenuItem(String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
  
  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: controller.logout,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
        ),
        child: const Text('退出登录'),
      ),
    );
  }
}
