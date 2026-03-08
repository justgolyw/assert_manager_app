# 个人资产管理App - 需求和设计文档

## 项目概述

### 项目名称
个人资产管理App

### 项目目标
开发一款功能完善、界面简洁大气的个人资产管理移动应用，帮助用户管理资产、制定存钱计划、记录收支。

---

## 一、功能需求

### 1. 资产管理模块

#### 1.1 账户管理
- **支持的账户类型**
  - 微信钱包
  - 支付宝
  - 银行卡（储蓄卡、信用卡）
  - 现金
  - 其他自定义账户

- **账户信息**
  - 账户名称
  - 账户类型
  - 当前余额
  - 账户图标/颜色
  - 备注信息

- **账户操作**
  - 添加新账户
  - 编辑账户信息
  - 删除账户（需确认）
  - 调整账户余额
  - 账户排序

#### 1.2 资产总览
- 总资产统计
- 各账户余额展示
- 资产分布饼图
- 资产变化趋势图

---

### 2. 存钱计划模块

#### 2.1 计划创建
- **计划信息**
  - 计划名称
  - 目标金额
  - 截止日期
  - 初始金额
  - 计划描述

#### 2.2 计划管理
- 查看所有计划列表
- 编辑计划信息
- 删除计划
- 暂停/激活计划

#### 2.3 进度跟踪
- 实时计算当前进度
- 进度百分比显示
- 进度条可视化
- 距离目标还差多少金额
- 剩余天数提示

#### 2.4 存钱记录
- 向计划存入金额
- 存入时间记录
- 存入备注
- 存入历史记录

#### 2.5 提醒功能
- **提醒规则**
  - 计划截止前7天开始提醒
  - 每天检查未完成的计划
  - 提醒内容：当前进度、剩余天数、还差金额

---

### 3. 记账功能模块

#### 3.1 支出记录
- **记录信息**
  - 支出金额
  - 支出日期
  - 支出类别
  - 支出账户
  - 备注信息
  - 小票/照片附件（可选）

#### 3.2 收入记录
- **记录信息**
  - 收入金额
  - 收入日期
  - 收入类别
  - 收入账户
  - 备注信息

#### 3.3 类别管理
- **预设类别**
  - 支出：餐饮、交通、购物、娱乐、医疗、教育、住房、通讯、其他
  - 收入：工资、奖金、投资、兼职、红包、其他

- **自定义类别**
  - 添加新类别
  - 编辑类别
  - 删除类别
  - 类别图标

#### 3.4 统计分析
- **时间维度**
  - 周统计
  - 月统计
  - 年统计
  - 自定义时间段

- **统计内容**
  - 总收入/总支出
  - 收支对比
  - 各类别支出占比
  - 支出趋势图
  - 账户收支明细

#### 3.5 记录管理
- 查看记录列表
- 编辑记录
- 删除记录
- 搜索记录
- 按日期/类别筛选

---

## 二、技术架构

### 2.1 技术栈选择

#### 前端框架
- **框架：** React Native 或 Flutter
- **推荐：** Flutter（跨平台性能更好，UI更美观）

#### 状态管理
- Provider 或 Riverpod（Flutter）

#### 本地存储
- SQLite 或 Hive
- 用于存储账户、计划、记账数据

#### 图表库
- fl_chart（Flutter）
- 用于资产分布、趋势图、统计图表

#### 提醒功能
- flutter_local_notifications
- 用于存钱计划提醒

#### 日期选择
- date_time_picker

### 2.2 项目结构

```
asset_manager_app/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   ├── account.dart
│   │   ├── saving_plan.dart
│   │   ├── transaction.dart
│   │   └── category.dart
│   ├── providers/
│   │   ├── account_provider.dart
│   │   ├── saving_plan_provider.dart
│   │   └── transaction_provider.dart
│   ├── screens/
│   │   ├── home/
│   │   │   └── home_screen.dart
│   │   ├── assets/
│   │   │   ├── assets_screen.dart
│   │   │   └── account_detail_screen.dart
│   │   ├── saving/
│   │   │   ├── saving_plans_screen.dart
│   │   │   ├── plan_detail_screen.dart
│   │   │   └── create_plan_screen.dart
│   │   ├── transactions/
│   │   │   ├── transactions_screen.dart
│   │   │   ├── add_transaction_screen.dart
│   │   │   └── statistics_screen.dart
│   │   └── settings/
│   │       └── settings_screen.dart
│   ├── widgets/
│   │   ├── account_card.dart
│   │   ├── plan_card.dart
│   │   ├── transaction_list.dart
│   │   └── charts/
│   │       ├── asset_pie_chart.dart
│   │       ├── trend_line_chart.dart
│   │       └── category_bar_chart.dart
│   ├── services/
│   │   ├── database_service.dart
│   │   └── notification_service.dart
│   ├── utils/
│   │   ├── constants.dart
│   │   ├── formats.dart
│   │   └── colors.dart
│   └── routes/
│       └── app_routes.dart
├── assets/
│   ├── icons/
│   └── images/
├── pubspec.yaml
└── README.md
```

---

## 三、数据库设计

### 3.1 数据表结构

#### 账户表 (accounts)
```sql
CREATE TABLE accounts (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  type TEXT NOT NULL,
  balance REAL NOT NULL DEFAULT 0,
  color TEXT,
  icon TEXT,
  notes TEXT,
  sort_order INTEGER DEFAULT 0,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
```

#### 存钱计划表 (saving_plans)
```sql
CREATE TABLE saving_plans (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  target_amount REAL NOT NULL,
  current_amount REAL NOT NULL DEFAULT 0,
  deadline DATE NOT NULL,
  description TEXT,
  is_active BOOLEAN DEFAULT 1,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
```

#### 存钱记录表 (saving_records)
```sql
CREATE TABLE saving_records (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  plan_id INTEGER NOT NULL,
  amount REAL NOT NULL,
  notes TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (plan_id) REFERENCES saving_plans(id)
);
```

#### 交易记录表 (transactions)
```sql
CREATE TABLE transactions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  type TEXT NOT NULL, -- 'income' or 'expense'
  amount REAL NOT NULL,
  category TEXT NOT NULL,
  account_id INTEGER NOT NULL,
  transaction_date DATE NOT NULL,
  notes TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (account_id) REFERENCES accounts(id)
);
```

#### 类别表 (categories)
```sql
CREATE TABLE categories (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  type TEXT NOT NULL, -- 'income' or 'expense'
  icon TEXT,
  color TEXT,
  is_default BOOLEAN DEFAULT 0,
  sort_order INTEGER DEFAULT 0
);
```

---

## 四、UI/UX设计

### 4.1 设计风格
- **整体风格：** 现代简约、清新大气
- **主色调：** 蓝色系（#1664ff、#4080ff）
- **辅助色：** 绿色（成功）、橙色（警告）、红色（错误）
- **背景色：** 浅灰（#f7f8fa）、白色（#ffffff）
- **圆角：** 12-16px
- **阴影：** 柔和的阴影效果

### 4.2 主要页面设计

#### 首页 (Home Screen)
- **顶部：** 总资产卡片（总金额、较昨日变化）
- **中部：** 资产概览（各账户快捷显示）
- **下部：** 最近交易（最近5条记录）
- **底部导航：** 首页、资产、存钱、记账、我的

#### 资产页面 (Assets Screen)
- **账户列表：** 卡片式展示各账户
- **总资产统计：** 顶部汇总
- **添加按钮：** 浮动操作按钮
- **资产分布图：** 饼图展示

#### 存钱计划页面 (Saving Plans Screen)
- **计划列表：** 卡片式展示
- **进度条：** 每个计划显示进度
- **创建按钮：** 浮动操作按钮
- **筛选：** 全部/进行中/已完成

#### 记账页面 (Transactions Screen)
- **记录列表：** 按时间倒序
- **快速记账：** 底部快捷按钮
- **统计入口：** 右上角统计按钮
- **筛选：** 日期/类别筛选

#### 统计页面 (Statistics Screen)
- **时间选择：** 周/月/年
- **收支概览：** 总收入、总支出、结余
- **图表展示：** 趋势图、饼图
- **类别排行：** 支出类别排行

---

## 五、开发计划

### 阶段一：项目初始化（1-2天）
- [ ] 创建Flutter项目
- [ ] 配置依赖和环境
- [ ] 搭建项目基础结构
- [ ] 设计主题和配色

### 阶段二：数据库和基础功能（2-3天）
- [ ] 设计并创建数据库
- [ ] 实现数据库服务层
- [ ] 创建数据模型
- [ ] 实现基础CRUD操作

### 阶段三：资产管理模块（2-3天）
- [ ] 账户列表页面
- [ ] 添加/编辑账户页面
- [ ] 资产总览页面
- [ ] 资产图表展示

### 阶段四：存钱计划模块（2-3天）
- [ ] 计划列表页面
- [ ] 创建/编辑计划页面
- [ ] 计划详情页面
- [ ] 进度跟踪功能
- [ ] 提醒功能实现

### 阶段五：记账功能模块（3-4天）
- [ ] 交易记录列表
- [ ] 添加/编辑交易页面
- [ ] 类别管理功能
- [ ] 统计分析页面
- [ ] 图表展示

### 阶段六：测试和优化（2-3天）
- [ ] 功能测试
- [ ] UI测试
- [ ] 性能优化
- [ ] Bug修复

### 阶段七：打包和发布（1-2天）
- [ ] APK打包
- [ ] 签名配置
- [ ] 最终测试
- [ ] 交付APK

---

## 六、验收标准

### 功能验收
- [ ] 所有核心功能正常运行
- [ ] 数据持久化正常
- [ ] 提醒功能正常触发
- [ ] 图表数据准确显示

### 性能验收
- [ ] 应用启动时间 < 2秒
- [ ] 页面切换流畅
- [ ] 无明显卡顿
- [ ] 内存占用合理

### 兼容性验收
- [ ] Android 8.0+ 兼容
- [ ] 不同屏幕尺寸适配
- [ ] 深色模式支持（可选）

---

## 七、后续扩展（可选）

### 功能扩展
- [ ] 数据备份和恢复
- [ ] 多币种支持
- [ ] 预算管理
- [ ] 账单提醒
- [ ] 数据导入导出
- [ ] 云同步
- [ ] 密码锁/指纹锁

### UI扩展
- [ ] 主题切换
- [ ] 自定义图标
- [ ] 手势操作
- [ ] 动画效果

---

## 附录

### A. 参考设计
- 钱迹App
- 随手记App
- 挖财记账App
- Mint App（国外）

### B. 技术参考
- Flutter官方文档
- Provider状态管理
- SQLite数据库操作
- fl_chart图表库
