import 'package:flutter/material.dart';

class AppColors {
  // 主色调 - 蓝色系
  static const Color primary = Color(0xFF1664FF);
  static const Color primaryLight = Color(0xFF4080FF);
  static const Color primaryDark = Color(0xFF0D47A1);
  
  // 辅助色
  static const Color success = Color(0xFF2ECC71);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFE74C3C);
  
  // 背景色
  static const Color background = Color(0xFFF7F8FA);
  static const Color surface = Color(0xFFFFFFFF);
  
  // 文字颜色
  static const Color textPrimary = Color(0xFF2C3E50);
  static const Color textSecondary = Color(0xFF7F8C8D);
  static const Color textLight = Color(0xFFBDC3C7);
  
  // 图表颜色
  static const List<Color> chartColors = [
    Color(0xFF1664FF),
    Color(0xFF2ECC71),
    Color(0xFFFF9800),
    Color(0xFFE74C3C),
    Color(0xFF9B59B6),
    Color(0xFF1ABC9C),
    Color(0xFF3498DB),
    Color(0xFFE67E22),
  ];
  
  // 账户类型颜色
  static const Map<String, Color> accountTypeColors = {
    'wechat': Color(0xFF07C160),
    'alipay': Color(0xFF1677FF),
    'bank_card': Color(0xFF1664FF),
    'credit_card': Color(0xFFFF6B6B),
    'cash': Color(0xFFFF9800),
    'other': Color(0xFF95A5A6),
  };
  
  // 账户类型图标
  static const Map<String, String> accountTypeIcons = {
    'wechat': '💬',
    'alipay': '💳',
    'bank_card': '🏦',
    'credit_card': '💳',
    'cash': '💵',
    'other': '📦',
  };
}
