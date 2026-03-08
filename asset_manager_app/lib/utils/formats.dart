class AppFormats {
  // 金额格式化
  static String formatCurrency(double amount) {
    return '¥${amount.toStringAsFixed(2)}';
  }

  // 金额格式化（不带符号）
  static String formatAmount(double amount) {
    return amount.toStringAsFixed(2);
  }

  // 日期格式化 - 年月日
  static String formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  // 日期格式化 - 月日
  static String formatShortDate(DateTime date) {
    return '${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  // 日期时间格式化
  static String formatDateTime(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  // 相对时间
  static String formatRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      if (difference.inHours == 0) {
        if (difference.inMinutes == 0) {
          return '刚刚';
        }
        return '${difference.inMinutes}分钟前';
      }
      return '${difference.inHours}小时前';
    } else if (difference.inDays == 1) {
      return '昨天';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}天前';
    } else {
      return formatDate(date);
    }
  }

  // 百分比格式化
  static String formatPercent(double value) {
    return '${(value * 100).toStringAsFixed(1)}%';
  }

  // 解析颜色字符串
  static int? colorFromString(String? colorString) {
    if (colorString == null) return null;
    if (colorString.startsWith('#')) {
      colorString = colorString.substring(1);
    }
    if (colorString.length == 6) {
      colorString = 'FF$colorString';
    }
    return int.tryParse(colorString, radix: 16);
  }

  // 颜色转字符串
  static String colorToString(int color) {
    return '#${color.toRadixString(16).substring(2).toUpperCase()}';
  }
}
