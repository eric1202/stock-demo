import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

class NetworkService extends GetxService {
  final Connectivity _connectivity = Connectivity();
  
  // 网络状态
  final RxBool isConnected = false.obs;
  final RxString connectionType = 'none'.obs;
  
  @override
  void onInit() {
    super.onInit();
    _initNetworkListener();
  }
  
  void _initNetworkListener() {
    // 监听网络状态变化
    _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
    
    // 获取初始网络状态
    _checkInitialConnection();
  }
  
  Future<void> _checkInitialConnection() async {
    final connectivityResult = await _connectivity.checkConnectivity();
    _updateConnectionStatus(connectivityResult);
  }
  
  void _updateConnectionStatus(ConnectivityResult result) {
    if (result == ConnectivityResult.none) {
      isConnected.value = false;
      connectionType.value = 'none';
    } else {
      isConnected.value = true;
      if (result == ConnectivityResult.wifi) {
        connectionType.value = 'wifi';
      } else if (result == ConnectivityResult.mobile) {
        connectionType.value = 'mobile';
      } else if (result == ConnectivityResult.ethernet) {
        connectionType.value = 'ethernet';
      } else {
        connectionType.value = 'other';
      }
    }
  }
  
  // 检查网络连接
  Future<bool> checkConnection() async {
    final connectivityResult = await _connectivity.checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }
  
  // 获取网络类型
  Future<String> getConnectionType() async {
    final connectivityResult = await _connectivity.checkConnectivity();
    
    if (connectivityResult == ConnectivityResult.wifi) {
      return 'wifi';
    } else if (connectivityResult == ConnectivityResult.mobile) {
      return 'mobile';
    } else if (connectivityResult == ConnectivityResult.ethernet) {
      return 'ethernet';
    } else {
      return 'none';
    }
  }
  
  // 显示网络状态提示
  void showNetworkStatus() {
    if (!isConnected.value) {
      Get.snackbar(
        '网络连接',
        '当前无网络连接，请检查网络设置',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    }
  }
}
