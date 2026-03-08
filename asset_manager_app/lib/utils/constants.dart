class AppConstants {
  static const String appName = '嘻哈账本';
  
  // 数据库相关
  static const String dbName = 'asset_manager.db';
  static const int dbVersion = 1;
  
  // 账户类型
  static const String accountTypeWechat = 'wechat';
  static const String accountTypeAlipay = 'alipay';
  static const String accountTypeBankCard = 'bank_card';
  static const String accountTypeCreditCard = 'credit_card';
  static const String accountTypeCash = 'cash';
  static const String accountTypeOther = 'other';
  
  // 交易类型
  static const String transactionTypeIncome = 'income';
  static const String transactionTypeExpense = 'expense';
  
  // 默认类别
  static const List<Map<String, dynamic>> defaultExpenseCategories = [
    {'name': '餐饮', 'icon': '🍽️', 'color': '#FF6B6B'},
    {'name': '交通', 'icon': '🚗', 'color': '#4ECDC4'},
    {'name': '购物', 'icon': '🛒', 'color': '#45B7D1'},
    {'name': '娱乐', 'icon': '🎮', 'color': '#96CEB4'},
    {'name': '医疗', 'icon': '🏥', 'color': '#FFEAA7'},
    {'name': '教育', 'icon': '📚', 'color': '#DDA0DD'},
    {'name': '住房', 'icon': '🏠', 'color': '#98D8C8'},
    {'name': '通讯', 'icon': '📱', 'color': '#F7DC6F'},
    {'name': '其他', 'icon': '📦', 'color': '#BDC3C7'},
  ];
  
  static const List<Map<String, dynamic>> defaultIncomeCategories = [
    {'name': '工资', 'icon': '💰', 'color': '#2ECC71'},
    {'name': '奖金', 'icon': '🎁', 'color': '#3498DB'},
    {'name': '投资', 'icon': '📈', 'color': '#9B59B6'},
    {'name': '兼职', 'icon': '💼', 'color': '#E67E22'},
    {'name': '红包', 'icon': '🧧', 'color': '#E74C3C'},
    {'name': '其他', 'icon': '📦', 'color': '#BDC3C7'},
  ];
  
  // 通知相关
  static const int notificationChannelId = 1;
  static const String notificationChannelName = '存钱计划提醒';
  static const String notificationChannelDescription = '存钱计划截止提醒';
}
