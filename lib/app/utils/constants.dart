class AppConstants {
  // 应用信息
  static const String appName = '股票助手';
  static const String appVersion = '1.0.0';
  
  // API配置
  static const String apiBaseUrl = 'https://api.example.com';
  static const int apiTimeout = 10000;
  
  // 存储键名
  static const String keyUserToken = 'user_token';
  static const String keyUserInfo = 'user_info';
  static const String keyWatchlist = 'watchlist';
  static const String keyThemeMode = 'theme_mode';
  static const String keyLanguage = 'language';
  
  // 分页配置
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // 股票相关
  static const List<String> marketTypes = ['沪深A股', '港股', '美股'];
  static const List<String> stockCategories = ['银行', '科技', '医药', '消费', '能源'];
  
  // 交易相关
  static const List<String> orderTypes = ['市价单', '限价单', '止损单'];
  static const List<String> orderSides = ['买入', '卖出'];
  
  // 时间格式
  static const String dateFormat = 'yyyy-MM-dd';
  static const String timeFormat = 'HH:mm:ss';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';
  
  // 颜色值
  static const int primaryColorValue = 0xFF3182CE;
  static const int riseColorValue = 0xFFE53E3E;
  static const int fallColorValue = 0xFF38A169;
}

class ApiEndpoints {
  // 用户相关
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String userInfo = '/user/info';
  
  // 股票相关
  static const String stockList = '/stocks/list';
  static const String stockDetail = '/stocks/detail';
  static const String stockQuote = '/stocks/quote';
  static const String stockHistory = '/stocks/history';
  
  // 自选股
  static const String watchlist = '/user/watchlist';
  static const String addWatchlist = '/user/watchlist/add';
  static const String removeWatchlist = '/user/watchlist/remove';
  
  // 交易相关
  static const String accountInfo = '/trading/account';
  static const String positions = '/trading/positions';
  static const String orders = '/trading/orders';
  static const String placeOrder = '/trading/place-order';
  static const String cancelOrder = '/trading/cancel-order';
  
  // 资讯相关
  static const String newsList = '/news/list';
  static const String newsDetail = '/news/detail';
  static const String newsCategories = '/news/categories';
}

class ErrorMessages {
  static const String networkError = '网络连接失败，请检查网络设置';
  static const String serverError = '服务器错误，请稍后重试';
  static const String timeoutError = '请求超时，请稍后重试';
  static const String unknownError = '未知错误，请稍后重试';
  static const String loginRequired = '请先登录';
  static const String permissionDenied = '权限不足';
  static const String dataNotFound = '数据不存在';
}
