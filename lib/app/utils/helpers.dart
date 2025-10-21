import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AppHelpers {
  // 格式化价格
  static String formatPrice(double price, {int decimals = 2}) {
    return NumberFormat('#,##0.${'0' * decimals}').format(price);
  }
  
  // 格式化百分比
  static String formatPercent(double percent, {int decimals = 2}) {
    final sign = percent >= 0 ? '+' : '';
    return '$sign${percent.toStringAsFixed(decimals)}%';
  }
  
  // 格式化数量
  static String formatQuantity(int quantity) {
    if (quantity >= 10000) {
      return '${(quantity / 10000).toStringAsFixed(1)}万';
    } else if (quantity >= 1000) {
      return '${(quantity / 1000).toStringAsFixed(1)}千';
    } else {
      return quantity.toString();
    }
  }
  
  // 格式化时间
  static String formatTime(DateTime time, {String format = 'HH:mm'}) {
    return DateFormat(format).format(time);
  }
  
  // 格式化日期
  static String formatDate(DateTime date, {String format = 'yyyy-MM-dd'}) {
    return DateFormat(format).format(date);
  }
  
  // 格式化日期时间
  static String formatDateTime(DateTime dateTime, {String format = 'yyyy-MM-dd HH:mm'}) {
    return DateFormat(format).format(dateTime);
  }
  
  // 获取涨跌颜色
  static Color getChangeColor(double change) {
    if (change > 0) {
      return Colors.red;
    } else if (change < 0) {
      return Colors.green;
    } else {
      return Colors.grey;
    }
  }
  
  // 获取涨跌图标
  static IconData getChangeIcon(double change) {
    if (change > 0) {
      return Icons.trending_up;
    } else if (change < 0) {
      return Icons.trending_down;
    } else {
      return Icons.trending_flat;
    }
  }
  
  // 验证股票代码
  static bool isValidStockCode(String code) {
    // 简单的股票代码验证
    return RegExp(r'^[0-9]{6}$').hasMatch(code);
  }
  
  // 验证手机号
  static bool isValidPhone(String phone) {
    return RegExp(r'^1[3-9]\d{9}$').hasMatch(phone);
  }
  
  // 验证邮箱
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
  
  // 显示确认对话框
  static Future<bool?> showConfirmDialog(
    BuildContext context, {
    required String title,
    required String content,
    String confirmText = '确定',
    String cancelText = '取消',
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(cancelText),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(confirmText),
          ),
        ],
      ),
    );
  }
  
  // 显示加载对话框
  static void showLoadingDialog(BuildContext context, {String? message}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(),
            if (message != null) ...[
              const SizedBox(width: 16),
              Text(message),
            ],
          ],
        ),
      ),
    );
  }
  
  // 隐藏加载对话框
  static void hideLoadingDialog(BuildContext context) {
    Navigator.of(context).pop();
  }
  
  // 显示成功消息
  static void showSuccessMessage(String message) {
    // 这里可以使用Get.snackbar或其他方式显示消息
  }
  
  // 显示错误消息
  static void showErrorMessage(String message) {
    // 这里可以使用Get.snackbar或其他方式显示消息
  }
  
  // 获取屏幕尺寸
  static Size getScreenSize(BuildContext context) {
    return MediaQuery.of(context).size;
  }
  
  // 检查是否为平板
  static bool isTablet(BuildContext context) {
    final size = getScreenSize(context);
    return size.width > 600;
  }
  
  // 获取安全区域
  static EdgeInsets getSafeArea(BuildContext context) {
    return MediaQuery.of(context).padding;
  }
}
