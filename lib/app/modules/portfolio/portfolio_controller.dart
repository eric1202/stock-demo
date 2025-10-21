import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PortfolioController extends GetxController {
  // final StorageService _storageService = Get.find<StorageService>();
  
  // 自选股列表
  final RxList<Map<String, dynamic>> watchlist = <Map<String, dynamic>>[].obs;
  
  @override
  void onInit() {
    super.onInit();
    loadWatchlist();
  }
  
  // 加载自选股列表
  void loadWatchlist() {
    // final List<String> stockCodes = _storageService.getWatchlist();
    final List<String> stockCodes = ['000001', '000002', '600036']; // 模拟数据
    
    // 模拟股票数据
    final Map<String, Map<String, dynamic>> stockData = {
      '000001': {
        'symbol': '000001',
        'name': '平安银行',
        'price': 12.45,
        'change': 2.35,
        'volume': 1234567,
      },
      '000002': {
        'symbol': '000002',
        'name': '万科A',
        'price': 18.67,
        'change': -1.23,
        'volume': 987654,
      },
      '600036': {
        'symbol': '600036',
        'name': '招商银行',
        'price': 35.89,
        'change': 0.89,
        'volume': 2345678,
      },
    };
    
    watchlist.value = stockCodes
        .map((code) => stockData[code])
        .where((stock) => stock != null)
        .cast<Map<String, dynamic>>()
        .toList();
  }
  
  // 刷新数据
  Future<void> refreshData() async {
    await Future.delayed(const Duration(seconds: 1));
    loadWatchlist();
  }
  
  // 添加股票
  void addStock() {
    Get.dialog(
      AlertDialog(
        title: const Text('添加自选股'),
        content: TextField(
          decoration: const InputDecoration(
            hintText: '请输入股票代码',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (value) {
            if (value.isNotEmpty) {
              _addStockToWatchlist(value);
              Get.back();
            }
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              // 这里可以添加搜索功能
              Get.back();
            },
            child: const Text('搜索'),
          ),
        ],
      ),
    );
  }
  
  void _addStockToWatchlist(String stockCode) {
    // final currentWatchlist = _storageService.getWatchlist();
    // if (!currentWatchlist.contains(stockCode)) {
    //   _storageService.addToWatchlist(stockCode);
    //   loadWatchlist();
    //   Get.snackbar('成功', '已添加到自选股');
    // } else {
    //   Get.snackbar('提示', '该股票已在自选股中');
    // }
    Get.snackbar('成功', '已添加到自选股');
  }
  
  // 编辑自选股
  void editPortfolio() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('自选股管理', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('清空自选股'),
              leading: const Icon(Icons.clear_all),
              onTap: () {
                _clearWatchlist();
                Get.back();
              },
            ),
            ListTile(
              title: const Text('导入自选股'),
              leading: const Icon(Icons.upload),
              onTap: () {
                Get.snackbar('提示', '导入功能开发中');
                Get.back();
              },
            ),
            ListTile(
              title: const Text('导出自选股'),
              leading: const Icon(Icons.download),
              onTap: () {
                Get.snackbar('提示', '导出功能开发中');
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }
  
  void _clearWatchlist() {
    Get.dialog(
      AlertDialog(
        title: const Text('确认清空'),
        content: const Text('确定要清空所有自选股吗？'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              // _storageService.saveWatchlist([]);
              loadWatchlist();
              Get.back();
              Get.snackbar('成功', '已清空自选股');
            },
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }
  
  // 股票点击事件
  void onStockTap(Map<String, dynamic> stock) {
    Get.snackbar(
      '股票详情',
      '${stock['name']} (${stock['symbol']})',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
  
  // 显示股票选项
  void showStockOptions(Map<String, dynamic> stock) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${stock['name']} (${stock['symbol']})',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('查看详情'),
              leading: const Icon(Icons.info),
              onTap: () {
                onStockTap(stock);
                Get.back();
              },
            ),
            ListTile(
              title: const Text('移除自选'),
              leading: const Icon(Icons.remove_circle),
              onTap: () {
                _removeFromWatchlist(stock['symbol']);
                Get.back();
              },
            ),
            ListTile(
              title: const Text('设置提醒'),
              leading: const Icon(Icons.notifications),
              onTap: () {
                Get.snackbar('提示', '提醒功能开发中');
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }
  
  void _removeFromWatchlist(String stockCode) {
    // _storageService.removeFromWatchlist(stockCode);
    loadWatchlist();
    Get.snackbar('成功', '已从自选股中移除');
  }
}
