import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  // final StorageService _storageService = Get.find<StorageService>();
  
  // 表单控制器
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  
  // 状态
  final RxBool isLoading = false.obs;
  final RxBool isPasswordHidden = true.obs;
  
  @override
  void onInit() {
    super.onInit();
    _checkLoginStatus();
  }
  
  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
  
  // 检查登录状态
  void _checkLoginStatus() {
    // final token = _storageService.getUserToken();
    // if (token != null) {
    //   // 已登录，跳转到主页
    //   Get.offAllNamed('/main');
    // }
  }
  
  // 登录
  Future<void> login() async {
    if (usernameController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar('提示', '请输入用户名和密码');
      return;
    }
    
    try {
      isLoading.value = true;
      
      // 模拟登录请求
      await Future.delayed(const Duration(seconds: 2));
      
      // 模拟登录成功
      if (usernameController.text == 'admin' && passwordController.text == '123456') {
        // 保存用户信息
        // _storageService.saveUserToken('mock_token_${DateTime.now().millisecondsSinceEpoch}');
        // _storageService.saveUserInfo({
        //   'username': usernameController.text,
        //   'nickname': '股票投资者',
        //   'avatar': '',
        // });
        
        Get.snackbar('成功', '登录成功');
        Get.offAllNamed('/main');
      } else {
        Get.snackbar('错误', '用户名或密码错误');
      }
      
    } catch (e) {
      Get.snackbar('错误', '登录失败: $e');
    } finally {
      isLoading.value = false;
    }
  }
  
  // 切换密码显示
  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }
  
  // 注册
  void register() {
    Get.dialog(
      AlertDialog(
        title: const Text('注册账号'),
        content: const Text('注册功能开发中，敬请期待！'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }
  
  // 忘记密码
  void forgotPassword() {
    Get.dialog(
      AlertDialog(
        title: const Text('忘记密码'),
        content: const Text('密码重置功能开发中，敬请期待！'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }
}
