import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'portfolio_controller.dart';

class PortfolioPage extends GetView<PortfolioController> {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('自选股'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: controller.addStock,
          ),
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: controller.editPortfolio,
          ),
        ],
      ),
      body: Obx(() {
        if (controller.watchlist.isEmpty) {
          return _buildEmptyState();
        }
        
        return RefreshIndicator(
          onRefresh: controller.refreshData,
          child: ListView.builder(
            itemCount: controller.watchlist.length,
            itemBuilder: (context, index) {
              final stock = controller.watchlist[index];
              return _buildStockItem(stock);
            },
          ),
        );
      }),
    );
  }
  
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.star_border,
            size: 64,
            color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.3),
          ),
          const SizedBox(height: 16),
          Text(
            '暂无自选股',
            style: Get.theme.textTheme.headlineSmall?.copyWith(
              color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '点击右上角 + 添加股票到自选',
            style: Get.theme.textTheme.bodyMedium?.copyWith(
              color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: controller.addStock,
            icon: const Icon(Icons.add),
            label: const Text('添加自选股'),
          ),
        ],
      ),
    );
  }
  
  Widget _buildStockItem(Map<String, dynamic> stock) {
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
        onLongPress: () => controller.showStockOptions(stock),
      ),
    );
  }
}
