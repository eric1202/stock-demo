import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'news_controller.dart';

class NewsPage extends GetView<NewsController> {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('资讯'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: controller.searchNews,
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: controller.filterNews,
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
            itemCount: controller.newsList.length,
            itemBuilder: (context, index) {
              final news = controller.newsList[index];
              return _buildNewsItem(news);
            },
          ),
        );
      }),
    );
  }
  
  Widget _buildNewsItem(Map<String, dynamic> news) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: InkWell(
        onTap: () => controller.onNewsTap(news),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getCategoryColor(news['category']),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      news['category'] ?? '资讯',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    news['time'] ?? '',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                news['title'] ?? '',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (news['summary'] != null) ...[
                const SizedBox(height: 8),
                Text(
                  news['summary'],
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    news['source'] ?? '未知来源',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                  if (news['readCount'] != null)
                    Text(
                      '${news['readCount']}阅读',
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Color _getCategoryColor(String? category) {
    switch (category) {
      case '热点':
        return Colors.red;
      case '政策':
        return Colors.blue;
      case '公司':
        return Colors.green;
      case '市场':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}
