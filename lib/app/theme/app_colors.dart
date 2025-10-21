import 'package:flutter/material.dart';

class AppColors {
  // 主色调
  static const Color primary = Color(0xFF3182CE);
  static const Color primaryDark = Color(0xFF2C5282);
  static const Color primaryLight = Color(0xFF63B3ED);
  
  // 证券专用颜色
  static const Color rise = Color(0xFFE53E3E);      // 上涨红色
  static const Color fall = Color(0xFF38A169);       // 下跌绿色
  static const Color flat = Color(0xFF718096);      // 平盘灰色
  
  // 浅色主题背景色
  static const Color background = Color(0xFFF7FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F5F9);
  
  // 深色主题背景色
  static const Color darkBackground = Color(0xFF1A202C);
  static const Color darkSurface = Color(0xFF2D3748);
  static const Color darkSurfaceVariant = Color(0xFF4A5568);
  
  // 浅色主题文字颜色
  static const Color textPrimary = Color(0xFF1A202C);
  static const Color textSecondary = Color(0xFF4A5568);
  static const Color textTertiary = Color(0xFF718096);
  static const Color textDisabled = Color(0xFFA0AEC0);
  
  // 深色主题文字颜色
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFE2E8F0);
  static const Color darkTextTertiary = Color(0xFFA0AEC0);
  static const Color darkTextDisabled = Color(0xFF718096);
  
  // 边框和分割线
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFEDF2F7);
  
  // 状态颜色
  static const Color success = Color(0xFF38A169);
  static const Color warning = Color(0xFFD69E2E);
  static const Color error = Color(0xFFE53E3E);
  static const Color info = Color(0xFF3182CE);
  
  // 渐变色
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient riseGradient = LinearGradient(
    colors: [Color(0xFFFC8181), rise],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient fallGradient = LinearGradient(
    colors: [Color(0xFF68D391), fall],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // 获取涨跌颜色
  static Color getChangeColor(double change, {bool isDark = false}) {
    if (change > 0) {
      return rise;
    } else if (change < 0) {
      return fall;
    } else {
      return isDark ? darkTextTertiary : textTertiary;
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
}