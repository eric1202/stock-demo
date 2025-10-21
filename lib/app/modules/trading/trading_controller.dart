import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TradingController extends GetxController {
  // 账户信息
  final RxDouble totalAssets = 100000.0.obs;
  final RxDouble availableCash = 50000.0.obs;
  final RxDouble marketValue = 50000.0.obs;
  final RxDouble todayPnL = 1250.0.obs;
  final RxDouble totalPnL = 3250.0.obs;
  
  // 持仓列表
  final RxList<Map<String, dynamic>> positions = <Map<String, dynamic>>[].obs;
  
  // 最近交易
  final RxList<Map<String, dynamic>> recentTrades = <Map<String, dynamic>>[].obs;
  
  @override
  void onInit() {
    super.onInit();
    _loadMockData();
  }
  
  void _loadMockData() {
    // 模拟持仓数据
    positions.value = [
      {
        'name': '平安银行',
        'symbol': '000001',
        'quantity': 1000,
        'currentPrice': 12.45,
        'costPrice': 11.80,
        'profit': 650.0,
      },
      {
        'name': '招商银行',
        'symbol': '600036',
        'quantity': 500,
        'currentPrice': 35.89,
        'costPrice': 34.50,
        'profit': 695.0,
      },
    ];
    
    // 模拟交易记录
    recentTrades.value = [
      {
        'name': '平安银行',
        'symbol': '000001',
        'type': 'buy',
        'quantity': 1000,
        'price': 12.20,
        'time': '2024-01-15 09:30',
      },
      {
        'name': '招商银行',
        'symbol': '600036',
        'type': 'sell',
        'quantity': 200,
        'price': 36.00,
        'time': '2024-01-14 14:30',
      },
    ];
  }
  
  // 显示账户信息
  void showAccountInfo() {
    Get.dialog(
      AlertDialog(
        title: const Text('账户详情'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildInfoRow('账户余额', '¥${availableCash.value.toStringAsFixed(2)}'),
            _buildInfoRow('持仓市值', '¥${marketValue.value.toStringAsFixed(2)}'),
            _buildInfoRow('总资产', '¥${totalAssets.value.toStringAsFixed(2)}'),
            _buildInfoRow('今日盈亏', '¥${todayPnL.value.toStringAsFixed(2)}'),
            _buildInfoRow('总盈亏', '¥${totalPnL.value.toStringAsFixed(2)}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('关闭'),
          ),
        ],
      ),
    );
  }
  
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
  
  // 买入股票
  void buyStock() {
    _showTradingDialog('买入');
  }
  
  // 卖出股票
  void sellStock() {
    _showTradingDialog('卖出');
  }
  
  void _showTradingDialog(String type) {
    Get.dialog(
      AlertDialog(
        title: Text('$type股票'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: '股票代码',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: '数量',
                border: const OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: '价格',
                border: const OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              Get.snackbar('提示', '$type订单已提交');
            },
            child: Text(type),
          ),
        ],
      ),
    );
  }
  
  // 撤单
  void cancelOrders() {
    Get.snackbar('提示', '撤单功能开发中');
  }
  
  // 查询订单
  void queryOrders() {
    Get.snackbar('提示', '订单查询功能开发中');
  }
  
  // 查看所有持仓
  void viewAllPositions() {
    Get.snackbar('提示', '持仓详情功能开发中');
  }
  
  // 查看所有交易
  void viewAllTrades() {
    Get.snackbar('提示', '交易记录功能开发中');
  }
}
