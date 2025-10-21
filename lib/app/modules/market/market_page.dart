import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'market_controller.dart';

class MarketPage extends GetView<MarketController> {
  const MarketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('行情'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: controller.searchStocks,
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: controller.filterStocks,
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        
        return RefreshIndicator(
          onRefresh: controller.refreshData,
          child: ListView.builder(
            itemCount: controller.stockList.length,
            itemBuilder: (context, index) {
              final stock = controller.stockList[index];
              return _buildStockItem(stock);
            },
          ),
        );
      }),
    );
  }
  
  Widget _buildStockItem(dynamic stock) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Get.theme.primaryColor,
          child: Text(
            stock['symbol']?.substring(0, 1) ?? '?',
            style: const TextStyle(color: Colors.white),
          ),
        ),
        title: Text(stock['name'] ?? '未知股票'),
        subtitle: Text(stock['symbol'] ?? ''),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '¥${stock['price']?.toStringAsFixed(2) ?? '0.00'}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '${stock['change']?.toStringAsFixed(2) ?? '0.00'}%',
              style: TextStyle(
                color: (stock['change'] ?? 0) >= 0 
                    ? Colors.red 
                    : Colors.green,
                fontSize: 12,
              ),
            ),
          ],
        ),
        onTap: () => controller.onStockTap(stock),
      ),
    );
  }
}
