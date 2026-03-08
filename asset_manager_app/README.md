# 资产管家 App

一款功能完善、界面简洁大气的个人资产管理移动应用，帮助用户管理资产、制定存钱计划、记录收支。

## 功能特点

### 1. 资产管理
- 支持多种账户类型：微信钱包、支付宝、银行卡、信用卡、现金等
- 账户信息管理：添加、编辑、删除账户
- 资产总览：展示总资产和各账户余额
- 资产分布图：饼图展示资产分布

### 2. 存钱计划
- 创建和管理存钱计划
- 实时进度跟踪
- 存入记录历史
- 截止日期提醒功能
- 进度可视化展示

### 3. 记账功能
- 收入和支出记录
- 预设和自定义类别
- 周/月/年统计分析
- 图表可视化展示
- 分类支出排行

## 技术栈

- **框架**: Flutter
- **状态管理**: Provider
- **本地数据库**: SQLite (sqflite)
- **图表库**: fl_chart
- **通知**: flutter_local_notifications
- **日期处理**: intl

## 项目结构

```
lib/
├── main.dart                    # 应用入口
├── models/                      # 数据模型
│   ├── account.dart
│   ├── saving_plan.dart
│   └── transaction.dart
├── providers/                   # 状态管理
│   ├── account_provider.dart
│   ├── saving_plan_provider.dart
│   └── transaction_provider.dart
├── screens/                     # 页面
│   ├── home/
│   ├── assets/
│   ├── saving/
│   └── transactions/
├── widgets/                     # 组件
│   ├── charts/
│   ├── account_card.dart
│   ├── plan_card.dart
│   ├── progress_bar.dart
│   └── transaction_list.dart
├── services/                    # 服务
│   ├── database_service.dart
│   └── notification_service.dart
└── utils/                       # 工具
    ├── colors.dart
    ├── constants.dart
    └── formats.dart
```

## 快速开始

### 环境要求

- Flutter SDK >= 3.0.0
- Dart SDK >= 3.0.0

### 安装依赖

```bash
flutter pub get
```

### 运行应用

```bash
flutter run
```

### 构建APK

```bash
flutter build apk --release
```

## 数据库设计

### 账户表 (accounts)
- id: 主键
- name: 账户名称
- type: 账户类型
- balance: 余额
- color: 卡片颜色
- icon: 图标
- notes: 备注

### 存钱计划表 (saving_plans)
- id: 主键
- name: 计划名称
- target_amount: 目标金额
- current_amount: 当前金额
- deadline: 截止日期
- description: 描述
- is_active: 是否激活

### 交易记录表 (transactions)
- id: 主键
- type: 收入/支出
- amount: 金额
- category: 类别
- account_id: 关联账户
- transaction_date: 交易日期
- notes: 备注

### 类别表 (categories)
- id: 主键
- name: 类别名称
- type: 收入/支出
- icon: 图标
- color: 颜色
- is_default: 是否默认

## UI设计

- **设计风格**: 现代简约、清新大气
- **主色调**: 蓝色系 (#1664ff)
- **辅助色**: 绿色(成功)、橙色(警告)、红色(错误)
- **背景色**: 浅灰 (#f7f8fa)
- **圆角**: 12-16px
- **阴影**: 柔和的阴影效果

## 后续扩展

- 数据备份和恢复
- 多币种支持
- 预算管理
- 账单提醒
- 数据导入导出
- 云同步
- 密码锁/指纹锁

## 许可证

MIT License
