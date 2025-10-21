import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'trading_controller.dart';

class TradingPage extends GetView<TradingController> {
  const TradingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('交易'),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_balance_wallet),
            onPressed: controller.showAccountInfo,
          ),
        ],
      ),
      body: Obx(() => SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAccountSummary(),
            const SizedBox(height: 16),
            _buildQuickActions(),
            const SizedBox(height: 16),
            _buildPositions(),
            const SizedBox(height: 16),
            _buildRecentTrades(),
          ],
        ),
      )),
    );
  }
  
  Widget _buildAccountSummary() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('账户总览', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildSummaryItem('总资产', '¥${controller.totalAssets.value.toStringAsFixed(2)}'),
                _buildSummaryItem('可用资金', '¥${controller.availableCash.value.toStringAsFixed(2)}'),
                _buildSummaryItem('持仓市值', '¥${controller.marketValue.value.toStringAsFixed(2)}'),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildSummaryItem('今日盈亏', '¥${controller.todayPnL.value.toStringAsFixed(2)}', 
                    color: controller.todayPnL.value >= 0 ? Colors.red : Colors.green),
                _buildSummaryItem('总盈亏', '¥${controller.totalPnL.value.toStringAsFixed(2)}',
                    color: controller.totalPnL.value >= 0 ? Colors.red : Colors.green),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSummaryItem(String label, String value, {Color? color}) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }
  
  Widget _buildQuickActions() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('快速操作', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton('买入', Icons.trending_up, Colors.red, controller.buyStock),
                _buildActionButton('卖出', Icons.trending_down, Colors.green, controller.sellStock),
                _buildActionButton('撤单', Icons.cancel, Colors.orange, controller.cancelOrders),
                _buildActionButton('查询', Icons.search, Colors.blue, controller.queryOrders),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildActionButton(String label, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
  
  Widget _buildPositions() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('持仓', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(
                  onPressed: controller.viewAllPositions,
                  child: const Text('查看全部'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (controller.positions.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Text('暂无持仓', style: TextStyle(color: Colors.grey)),
                ),
              )
            else
              ...controller.positions.take(3).map((position) => _buildPositionItem(position)),
          ],
        ),
      ),
    );
  }
  
  Widget _buildPositionItem(Map<String, dynamic> position) {
    final profit = position['profit'] ?? 0.0;
    return ListTile(
      title: Text(position['name'] ?? ''),
      subtitle: Text('${position['quantity']}股'),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text('¥${position['currentPrice']?.toStringAsFixed(2) ?? '0.00'}'),
          Text(
            '¥${profit.toStringAsFixed(2)}',
            style: TextStyle(
              color: profit >= 0 ? Colors.red : Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildRecentTrades() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('最近交易', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(
                  onPressed: controller.viewAllTrades,
                  child: const Text('查看全部'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (controller.recentTrades.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Text('暂无交易记录', style: TextStyle(color: Colors.grey)),
                ),
              )
            else
              ...controller.recentTrades.take(3).map((trade) => _buildTradeItem(trade)),
          ],
        ),
      ),
    );
  }
  
  Widget _buildTradeItem(Map<String, dynamic> trade) {
    final isBuy = trade['type'] == 'buy';
    return ListTile(
      leading: Icon(
        isBuy ? Icons.trending_up : Icons.trending_down,
        color: isBuy ? Colors.red : Colors.green,
      ),
      title: Text(trade['name'] ?? ''),
      subtitle: Text('${trade['quantity']}股 @ ¥${trade['price']?.toStringAsFixed(2) ?? '0.00'}'),
      trailing: Text(
        trade['time'] ?? '',
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
    );
  }
}
