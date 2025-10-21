import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ApiService extends GetxService {
  late dio.Dio _dio;
  final GetStorage _storage = GetStorage();
  
  // API基础配置
  static const String baseUrl = 'https://api.example.com'; // 替换为实际API地址
  static const int connectTimeout = 10000;
  static const int receiveTimeout = 10000;
  
  @override
  void onInit() {
    super.onInit();
    _initDio();
  }
  
  void _initDio() {
    _dio = dio.Dio(dio.BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: Duration(milliseconds: connectTimeout),
      receiveTimeout: Duration(milliseconds: receiveTimeout),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));
    
    // 添加拦截器
    _dio.interceptors.addAll([
      _AuthInterceptor(),
      _LogInterceptor(),
      _ErrorInterceptor(),
    ]);
  }
  
  // GET请求
  Future<dio.Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      return await _dio.get(path, queryParameters: queryParameters);
    } catch (e) {
      _handleError(e);
      rethrow;
    }
  }
  
  // POST请求
  Future<dio.Response> post(String path, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    try {
      return await _dio.post(path, data: data, queryParameters: queryParameters);
    } catch (e) {
      _handleError(e);
      rethrow;
    }
  }
  
  // PUT请求
  Future<dio.Response> put(String path, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    try {
      return await _dio.put(path, data: data, queryParameters: queryParameters);
    } catch (e) {
      _handleError(e);
      rethrow;
    }
  }
  
  // DELETE请求
  Future<dio.Response> delete(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      return await _dio.delete(path, queryParameters: queryParameters);
    } catch (e) {
      _handleError(e);
      rethrow;
    }
  }
  
  void _handleError(dynamic error) {
    if (error is dio.DioException) {
      switch (error.type) {
        case dio.DioExceptionType.connectionTimeout:
        case dio.DioExceptionType.sendTimeout:
        case dio.DioExceptionType.receiveTimeout:
          Get.snackbar('网络错误', '连接超时，请检查网络连接');
          break;
        case dio.DioExceptionType.badResponse:
          _handleHttpError(error.response);
          break;
        case dio.DioExceptionType.cancel:
          break;
        default:
          Get.snackbar('网络错误', '网络连接失败');
      }
    }
  }
  
  void _handleHttpError(dio.Response? response) {
    if (response == null) return;
    
    switch (response.statusCode) {
      case 401:
        // 未授权，清除token并跳转登录
        _storage.remove('token');
        Get.offAllNamed('/login');
        Get.snackbar('登录过期', '请重新登录');
        break;
      case 403:
        Get.snackbar('权限不足', '您没有权限访问此资源');
        break;
      case 404:
        Get.snackbar('请求失败', '请求的资源不存在');
        break;
      case 500:
        Get.snackbar('服务器错误', '服务器内部错误，请稍后重试');
        break;
      default:
        Get.snackbar('请求失败', '请求失败，状态码：${response.statusCode}');
    }
  }
}

// 认证拦截器
class _AuthInterceptor extends dio.Interceptor {
  final GetStorage _storage = GetStorage();
  
  @override
  void onRequest(dio.RequestOptions options, dio.RequestInterceptorHandler handler) {
    final token = _storage.read('token');
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}

// 日志拦截器
class _LogInterceptor extends dio.Interceptor {
  @override
  void onRequest(dio.RequestOptions options, dio.RequestInterceptorHandler handler) {
    print('🚀 请求: ${options.method} ${options.uri}');
    print('📝 请求头: ${options.headers}');
    if (options.data != null) {
      print('📦 请求体: ${options.data}');
    }
    handler.next(options);
  }
  
  @override
  void onResponse(dio.Response response, dio.ResponseInterceptorHandler handler) {
    print('✅ 响应: ${response.statusCode} ${response.requestOptions.uri}');
    print('📄 响应数据: ${response.data}');
    handler.next(response);
  }
}

// 错误拦截器
class _ErrorInterceptor extends dio.Interceptor {
  @override
  void onError(dio.DioException err, dio.ErrorInterceptorHandler handler) {
    print('❌ 错误: ${err.type} ${err.message}');
    handler.next(err);
  }
}
