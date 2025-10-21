import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../market/market_page.dart';
import '../portfolio/portfolio_page.dart';
import '../trading/trading_page.dart';
import '../news/news_page.dart';
import '../auth/profile_page.dart';

class MainController extends GetxController {
  // 当前选中的标签页索引
  final RxInt currentIndex = 0.obs;
  
  // 页面列表
  late final List<Widget> pages;
  
  @override
  void onInit() {
    super.onInit();
    _initPages();
  }
  
  void _initPages() {
    pages = [
      const MarketPage(),
      const PortfolioPage(),
      const TradingPage(),
      const NewsPage(),
      const ProfilePage(),
    ];
  }
  
  // 切换标签页
  void changeTab(int index) {
    if (index != currentIndex.value) {
      currentIndex.value = index;
    }
  }
  
  // 获取当前页面标题
  String getCurrentTitle() {
    switch (currentIndex.value) {
      case 0:
        return '行情';
      case 1:
        return '自选';
      case 2:
        return '交易';
      case 3:
        return '资讯';
      case 4:
        return '我的';
      default:
        return '股票助手';
    }
  }
}
