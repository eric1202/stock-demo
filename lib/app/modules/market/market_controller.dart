import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MarketController extends GetxController {
  // final ApiService _apiService = Get.find<ApiService>();
  
  // 股票列表
  final RxList<Map<String, dynamic>> stockList = <Map<String, dynamic>>[].obs;
  
  // 加载状态
  final RxBool isLoading = false.obs;
  
  // 搜索关键词
  final RxString searchKeyword = ''.obs;
  
  @override
  void onInit() {
    super.onInit();
    loadStockData();
  }
  
  // 加载股票数据
  Future<void> loadStockData() async {
    try {
      isLoading.value = true;
      
      // 模拟股票数据
      await Future.delayed(const Duration(seconds: 1));
      
      stockList.value = [
        {
          'symbol': '000001',
          'name': '平安银行',
          'price': 12.45,
          'change': 2.35,
          'volume': 1234567,
        },
        {
          'symbol': '000002',
          'name': '万科A',
          'price': 18.67,
          'change': -1.23,
          'volume': 987654,
        },
        {
          'symbol': '600036',
          'name': '招商银行',
          'price': 35.89,
          'change': 0.89,
          'volume': 2345678,
        },
        {
          'symbol': '600519',
          'name': '贵州茅台',
          'price': 1688.00,
          'change': 15.67,
          'volume': 123456,
        },
        {
          'symbol': '000858',
          'name': '五粮液',
          'price': 156.78,
          'change': -2.45,
          'volume': 456789,
        },
      ];
      
    } catch (e) {
      Get.snackbar('错误', '加载股票数据失败: $e');
    } finally {
      isLoading.value = false;
    }
  }
  
  // 刷新数据
  Future<void> refreshData() async {
    await loadStockData();
  }
  
  // 搜索股票
  void searchStocks() {
    Get.dialog(
      AlertDialog(
        title: const Text('搜索股票'),
        content: TextField(
          decoration: const InputDecoration(
            hintText: '请输入股票代码或名称',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            searchKeyword.value = value;
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              _performSearch();
              Get.back();
            },
            child: const Text('搜索'),
          ),
        ],
      ),
    );
  }
  
  void _performSearch() {
    if (searchKeyword.value.isEmpty) {
      loadStockData();
      return;
    }
    
    // 过滤股票列表
    stockList.value = stockList.where((stock) {
      return stock['name']?.toString().contains(searchKeyword.value) == true ||
             stock['symbol']?.toString().contains(searchKeyword.value) == true;
    }).toList();
  }
  
  // 筛选股票
  void filterStocks() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('筛选条件', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('涨幅榜'),
              onTap: () {
                _sortByChange(true);
                Get.back();
              },
            ),
            ListTile(
              title: const Text('跌幅榜'),
              onTap: () {
                _sortByChange(false);
                Get.back();
              },
            ),
            ListTile(
              title: const Text('成交量'),
              onTap: () {
                _sortByVolume();
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }
  
  void _sortByChange(bool ascending) {
    stockList.sort((a, b) {
      final changeA = a['change'] ?? 0.0;
      final changeB = b['change'] ?? 0.0;
      return ascending ? changeB.compareTo(changeA) : changeA.compareTo(changeB);
    });
  }
  
  void _sortByVolume() {
    stockList.sort((a, b) {
      final volumeA = a['volume'] ?? 0;
      final volumeB = b['volume'] ?? 0;
      return volumeB.compareTo(volumeA);
    });
  }
  
  // 股票点击事件
  void onStockTap(Map<String, dynamic> stock) {
    Get.snackbar(
      '股票详情',
      '${stock['name']} (${stock['symbol']})',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
