import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NewsController extends GetxController {
  // 资讯列表
  final RxList<Map<String, dynamic>> newsList = <Map<String, dynamic>>[].obs;
  
  // 加载状态
  final RxBool isLoading = false.obs;
  
  // 当前分类
  final RxString currentCategory = '全部'.obs;
  
  @override
  void onInit() {
    super.onInit();
    loadNewsData();
  }
  
  // 加载资讯数据
  Future<void> loadNewsData() async {
    try {
      isLoading.value = true;
      
      // 模拟资讯数据
      await Future.delayed(const Duration(seconds: 1));
      
      newsList.value = [
        {
          'id': '1',
          'title': '央行降准释放流动性，A股市场迎来新机遇',
          'summary': '央行宣布下调存款准备金率0.5个百分点，释放长期流动性约1万亿元，为实体经济提供更多资金支持...',
          'category': '政策',
          'source': '财经网',
          'time': '2024-01-15 09:30',
          'readCount': 12580,
        },
        {
          'id': '2',
          'title': '科技股集体上涨，创业板指涨超3%',
          'summary': '受政策利好影响，科技股今日表现强劲，多只个股涨停，创业板指数涨幅超过3%...',
          'category': '市场',
          'source': '证券时报',
          'time': '2024-01-15 10:15',
          'readCount': 8932,
        },
        {
          'id': '3',
          'title': '贵州茅台发布2023年业绩预告，净利润增长15%',
          'summary': '贵州茅台发布2023年度业绩预告，预计实现净利润约700亿元，同比增长15%...',
          'category': '公司',
          'source': '中国证券报',
          'time': '2024-01-15 11:00',
          'readCount': 15620,
        },
        {
          'id': '4',
          'title': '新能源汽车板块异动，多股涨停',
          'summary': '受政策支持和市场需求增长影响，新能源汽车板块今日表现活跃，多只个股涨停...',
          'category': '热点',
          'source': '东方财富',
          'time': '2024-01-15 13:45',
          'readCount': 11250,
        },
        {
          'id': '5',
          'title': '银行股集体回调，市场情绪谨慎',
          'summary': '受利率环境变化影响，银行股今日集体回调，市场情绪趋于谨慎...',
          'category': '市场',
          'source': '金融界',
          'time': '2024-01-15 14:30',
          'readCount': 6780,
        },
      ];
      
    } catch (e) {
      Get.snackbar('错误', '加载资讯失败: $e');
    } finally {
      isLoading.value = false;
    }
  }
  
  // 刷新数据
  Future<void> refreshData() async {
    await loadNewsData();
  }
  
  // 搜索资讯
  void searchNews() {
    Get.dialog(
      AlertDialog(
        title: const Text('搜索资讯'),
        content: TextField(
          decoration: const InputDecoration(
            hintText: '请输入关键词',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (value) {
            if (value.isNotEmpty) {
              _performSearch(value);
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
  
  void _performSearch(String keyword) {
    // 过滤资讯列表
    newsList.value = newsList.where((news) {
      return news['title']?.toString().toLowerCase().contains(keyword.toLowerCase()) == true ||
             news['summary']?.toString().toLowerCase().contains(keyword.toLowerCase()) == true;
    }).toList();
  }
  
  // 筛选资讯
  void filterNews() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('筛选条件', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildFilterOption('全部', '全部'),
            _buildFilterOption('热点', '热点'),
            _buildFilterOption('政策', '政策'),
            _buildFilterOption('公司', '公司'),
            _buildFilterOption('市场', '市场'),
          ],
        ),
      ),
    );
  }
  
  Widget _buildFilterOption(String label, String value) {
    return ListTile(
      title: Text(
        label,
        style: TextStyle(
          color: currentCategory.value == value ? Get.theme.primaryColor : null,
          fontWeight: currentCategory.value == value ? FontWeight.bold : null,
        ),
      ),
      onTap: () {
        currentCategory.value = value;
        _filterByCategory(value);
        Get.back();
      },
    );
  }
  
  void _filterByCategory(String category) {
    if (category == '全部') {
      loadNewsData();
    } else {
      newsList.value = newsList.where((news) {
        return news['category'] == category;
      }).toList();
    }
  }
  
  // 资讯点击事件
  void onNewsTap(Map<String, dynamic> news) {
    Get.dialog(
      AlertDialog(
        title: Text(news['title'] ?? ''),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (news['summary'] != null) ...[
                Text(news['summary']),
                const SizedBox(height: 16),
              ],
              const Divider(),
              const SizedBox(height: 8),
              Text('来源: ${news['source'] ?? '未知'}'),
              Text('时间: ${news['time'] ?? ''}'),
              if (news['readCount'] != null)
                Text('阅读量: ${news['readCount']}'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('关闭'),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              Get.snackbar('提示', '分享功能开发中');
            },
            child: const Text('分享'),
          ),
        ],
      ),
    );
  }
}
