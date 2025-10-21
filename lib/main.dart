import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart'; // Ensure this is imported
import 'app/routes/app_pages.dart';
import 'app/theme/app_theme.dart';
import 'app/services/api_service.dart';
import 'app/services/storage_service.dart';
import 'app/services/network_service.dart';
import 'app/services/localization_service.dart';
import 'app/translations/app_translations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 1. 初始化GetStorage的底层存储机制
  await GetStorage.init();
  
  // 2. 注册GetStorage实例到GetX容器 (The crucial missing step)
  // 必须在任何依赖于GetStorage的服务(如StorageService)之前调用
  Get.put(GetStorage());
  
  // 初始化服务
  // StorageService现在可以安全地在内部使用Get.find<GetStorage>()或GetStorage()
  Get.put(StorageService());
  Get.put(ApiService());
  Get.put(NetworkService());
  Get.put(LocalizationService());
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: '股票助手',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: AppTheme.currentThemeMode,
      translations: AppTranslations(),
      locale: const Locale('zh', 'CN'),
      fallbackLocale: const Locale('zh', 'CN'),
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      defaultTransition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 300),
      debugShowCheckedModeBanner: false,
    );
  }
}
