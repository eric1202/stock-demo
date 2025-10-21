import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';

class StorageService extends GetxService {
  late GetStorage _storage;
  
  @override
  void onInit() {
    super.onInit();
    _storage = GetStorage();
  }
  
  // 用户相关存储
  void saveUserToken(String token) {
    _storage.write('user_token', token);
  }
  
  String? getUserToken() {
    return _storage.read('user_token');
  }
  
  void saveUserInfo(Map<String, dynamic> userInfo) {
    _storage.write('user_info', userInfo);
  }
  
  Map<String, dynamic>? getUserInfo() {
    return _storage.read('user_info');
  }
  
  void clearUserData() {
    _storage.remove('user_token');
    _storage.remove('user_info');
  }
  
  // 自选股相关存储
  void saveWatchlist(List<String> stockCodes) {
    _storage.write('watchlist', stockCodes);
  }
  
  List<String> getWatchlist() {
    return List<String>.from(_storage.read('watchlist') ?? []);
  }
  
  void addToWatchlist(String stockCode) {
    List<String> watchlist = getWatchlist();
    if (!watchlist.contains(stockCode)) {
      watchlist.add(stockCode);
      saveWatchlist(watchlist);
    }
  }
  
  void removeFromWatchlist(String stockCode) {
    List<String> watchlist = getWatchlist();
    watchlist.remove(stockCode);
    saveWatchlist(watchlist);
  }
  
  // 应用设置存储
  void saveThemeMode(String mode) {
    _storage.write('theme_mode', mode);
  }
  
  String getThemeMode() {
    return _storage.read('theme_mode') ?? 'light';
  }
  
  void saveLanguage(String language) {
    _storage.write('language', language);
  }
  
  String getLanguage() {
    return _storage.read('language') ?? 'zh_CN';
  }
  
  // 通用存储方法
  void save(String key, dynamic value) {
    _storage.write(key, value);
  }
  
  T? read<T>(String key) {
    return _storage.read(key);
  }
  
  void remove(String key) {
    _storage.remove(key);
  }
  
  void clear() {
    _storage.erase();
  }
  
  // 检查键是否存在
  bool hasKey(String key) {
    return _storage.hasData(key);
  }
}
