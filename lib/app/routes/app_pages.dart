import 'package:get/get.dart';
import '../modules/auth/login_page.dart';
import '../modules/market/market_page.dart';
import '../modules/portfolio/portfolio_page.dart';
import '../modules/trading/trading_page.dart';
import '../modules/news/news_page.dart';
import '../modules/main/main_page.dart';
import '../modules/main/main_binding.dart';
import '../modules/auth/auth_binding.dart';
import '../modules/market/market_binding.dart';
import '../modules/portfolio/portfolio_binding.dart';
import '../modules/trading/trading_binding.dart';
import '../modules/news/news_binding.dart';

class AppPages {
  static const initial = Routes.main;
  
  static final routes = [
    // 主页面
    GetPage(
      name: Routes.main,
      page: () => const MainPage(),
      binding: MainBinding(),
    ),
    
    // 认证模块
    GetPage(
      name: Routes.login,
      page: () => const LoginPage(),
      binding: AuthBinding(),
    ),
    
    // 行情模块
    GetPage(
      name: Routes.market,
      page: () => const MarketPage(),
      binding: MarketBinding(),
    ),
    
    // 自选股模块
    GetPage(
      name: Routes.portfolio,
      page: () => const PortfolioPage(),
      binding: PortfolioBinding(),
    ),
    
    // 交易模块
    GetPage(
      name: Routes.trading,
      page: () => const TradingPage(),
      binding: TradingBinding(),
    ),
    
    // 资讯模块
    GetPage(
      name: Routes.news,
      page: () => const NewsPage(),
      binding: NewsBinding(),
    ),
  ];
}

class Routes {
  static const main = '/main';
  static const login = '/login';
  static const market = '/market';
  static const portfolio = '/portfolio';
  static const trading = '/trading';
  static const news = '/news';
}
