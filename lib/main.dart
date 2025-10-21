import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app/routes/app_pages.dart';
import 'app/theme/app_theme.dart';
import 'app/services/api_service.dart';
import 'app/services/storage_service.dart';
import 'app/services/network_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 初始化GetStorage
  await GetStorage.init();
  
  // 初始化服务
  Get.put(StorageService());
  Get.put(ApiService());
  Get.put(NetworkService());
  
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
      themeMode: ThemeMode.system,
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      defaultTransition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 300),
      debugShowCheckedModeBanner: false,
    );
  }
}
