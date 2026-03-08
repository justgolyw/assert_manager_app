# 资产管家App - 完整构建指南

## 📦 项目概述

这是一个功能完整的个人资产管理Flutter应用，包含三大核心功能：
- 🏦 资产管理（微信、支付宝、银行卡等）
- 🎯 存钱计划（目标制定、进度跟踪、提醒）
- 📊 记账功能（分类管理、周/月/年统计）

---

## 🚀 快速开始

### 前置要求

在开始构建之前，请确保您的机器上已安装：

1. **Flutter SDK** (>= 3.0.0)
   - 下载地址：https://flutter.cn/docs/get-started/install
   - 或使用镜像：https://docs.flutter.cn/community/china/

2. **Android Studio** (最新版本)
   - 下载地址：https://developer.android.com/studio
   - 安装后需要配置Android SDK

3. **Git** (可选，用于版本控制)

---

## 📋 详细构建步骤

### 第一步：获取项目代码

项目位置：`/root/.openclaw/workspace/asset_manager_app/`

将整个 `asset_manager_app` 文件夹复制到您的开发机器上。

### 第二步：配置Flutter环境（中国用户）

如果您在中国，建议配置Flutter国内镜像以加快下载速度：

**Windows:**
```powershell
$env:PUB_HOSTED_URL="https://pub.flutter-io.cn"
$env:FLUTTER_STORAGE_BASE_URL="https://storage.flutter-io.cn"
```

**macOS/Linux:**
```bash
export PUB_HOSTED_URL=https://pub.flutter-io.cn
export FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn
```

### 第三步：检查Flutter环境

在项目根目录下运行：

```bash
flutter doctor
```

确保所有检查项都通过（除了Chrome和Linux toolchain可以忽略）。

### 第四步：安装项目依赖

在项目根目录下运行：

```bash
cd asset_manager_app
flutter pub get
```

这将安装所有在 `pubspec.yaml` 中定义的依赖包。

### 第五步：配置Android签名（可选，用于Release版本）

如果要构建Release版本的APK，需要配置签名：

1. 在 `android/key.properties` 创建签名配置文件（如果不存在）
2. 或使用Debug版本进行测试

### 第六步：构建APK

#### 构建Debug版本（用于测试）

```bash
flutter build apk --debug
```

输出位置：`build/app/outputs/flutter-apk/app-debug.apk`

#### 构建Release版本（用于发布）

```bash
flutter build apk --release
```

输出位置：`build/app/outputs/flutter-apk/app-release.apk`

#### 构建所有ABI版本（推荐）

```bash
flutter build apk --split-per-abi
```

这会生成多个APK文件，适配不同的CPU架构。

---

## 📱 安装和测试

### 在Android设备上安装

1. 将生成的APK文件传输到您的Android设备
2. 在设备上允许"安装未知来源应用"
3. 点击APK文件进行安装
4. 打开应用开始使用！

### 使用模拟器测试

如果您没有真实设备，可以使用Android模拟器：

1. 在Android Studio中创建一个虚拟设备
2. 运行模拟器
3. 在项目目录运行：
   ```bash
   flutter run
   ```

---

## 🔧 常见问题

### Q: `flutter pub get` 下载很慢怎么办？

A: 确保已配置Flutter国内镜像（见第二步），或者使用VPN。

### Q: 构建时提示Android SDK未找到？

A: 打开Android Studio，进入SDK Manager，安装所需的SDK版本。

### Q: 如何修改应用图标和名称？

A: 
- 应用名称：修改 `android/app/src/main/AndroidManifest.xml` 中的 `android:label`
- 应用图标：替换 `android/app/src/main/res/mipmap-*/` 下的图标文件

### Q: 如何修改应用包名？

A: 修改 `android/app/build.gradle` 中的 `applicationId`，同时更新相关的目录结构。

---

## 📁 项目结构说明

```
asset_manager_app/
├── lib/                    # 源代码目录
│   ├── main.dart          # 应用入口
│   ├── models/            # 数据模型
│   ├── providers/         # 状态管理
│   ├── screens/           # 页面
│   ├── widgets/           # 组件
│   ├── services/          # 服务
│   └── utils/             # 工具
├── android/               # Android配置
├── pubspec.yaml           # 依赖配置
└── README.md             # 项目说明
```

---

## 🎯 核心功能说明

### 1. 资产管理
- 支持多种账户类型：微信、支付宝、银行卡、信用卡、现金
- 账户添加、编辑、删除
- 资产分布图和统计
- 自定义账户颜色和图标

### 2. 存钱计划
- 创建和管理存钱目标
- 实时进度跟踪和可视化
- 存入记录历史
- 截止日期提醒（计划截止前7天开始提醒）

### 3. 记账功能
- 收入和支出记录
- 预设类别管理
- 周/月/年统计分析
- 图表可视化展示

---

## 📞 技术支持

如果在构建过程中遇到问题：

1. 查看Flutter官方文档：https://flutter.cn/docs
2. 查看错误日志，搜索相关解决方案
3. 确保所有依赖版本兼容

---

## ✅ 检查清单

构建前请确认：

- [ ] Flutter SDK已正确安装
- [ ] `flutter doctor` 检查通过
- [ ] 项目依赖已安装 (`flutter pub get`)
- [ ] Android SDK已配置
- [ ] 有Android设备或模拟器可用

---

**祝构建顺利！🎉**

如有任何问题，请随时询问！
