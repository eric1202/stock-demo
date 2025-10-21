import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LocalizationService extends GetxService {
  final GetStorage _storage = GetStorage();
  
  // 当前语言
  final RxString currentLanguage = 'zh_CN'.obs;
  
  // 支持的语言列表
  static const List<Map<String, String>> supportedLanguages = [
    {'code': 'zh_CN', 'name': '中文', 'nativeName': '中文'},
    {'code': 'en_US', 'name': 'English', 'nativeName': 'English'},
  ];
  
  @override
  void onInit() {
    super.onInit();
    _loadLanguage();
  }
  
  // 加载保存的语言设置
  void _loadLanguage() {
    final savedLanguage = _storage.read('language') ?? 'zh_CN';
    currentLanguage.value = savedLanguage;
    _changeLanguage(savedLanguage);
  }
  
  // 切换语言
  void changeLanguage(String languageCode) {
    if (languageCode != currentLanguage.value) {
      currentLanguage.value = languageCode;
      _storage.write('language', languageCode);
      _changeLanguage(languageCode);
    }
  }
  
  void _changeLanguage(String languageCode) {
    final parts = languageCode.split('_');
    Get.updateLocale(Locale(parts[0], parts.length > 1 ? parts[1] : ''));
  }
  
  // 获取当前语言信息
  Map<String, String> getCurrentLanguageInfo() {
    return supportedLanguages.firstWhere(
      (lang) => lang['code'] == currentLanguage.value,
      orElse: () => supportedLanguages.first,
    );
  }
  
  // 检查是否为中文
  bool get isChinese => currentLanguage.value.startsWith('zh');
  
  // 检查是否为英文
  bool get isEnglish => currentLanguage.value.startsWith('en');
}
