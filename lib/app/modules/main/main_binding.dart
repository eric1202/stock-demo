import 'package:get/get.dart';
import 'main_controller.dart';
import '../market/market_controller.dart';
import '../portfolio/portfolio_controller.dart';
import '../trading/trading_controller.dart';
import '../news/news_controller.dart';
import '../auth/profile_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());
    Get.lazyPut<MarketController>(() => MarketController());
    Get.lazyPut<PortfolioController>(() => PortfolioController());
    Get.lazyPut<TradingController>(() => TradingController());
    Get.lazyPut<NewsController>(() => NewsController());
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
