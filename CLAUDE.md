# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

---

## Project Overview

**资产管家 (Asset Manager)** - A personal asset management Flutter app that helps users manage their accounts, create saving plans, and track income/expense transactions.

**Key Features:**
- 🏦 Account management (WeChat, Alipay, bank cards, credit cards, cash)
- 🎯 Saving plans with progress tracking and deadline reminders
- 📊 Transaction tracking with weekly/monthly/yearly statistics and charts

**Tech Stack:**
- Framework: Flutter (SDK >=3.0.0)
- State Management: Provider
- Database: SQLite (sqflite)
- Charts: fl_chart
- Notifications: flutter_local_notifications
- Date/Time: intl

---

## Common Commands

| Command | Description |
|---------|-------------|
| `cd asset_manager_app` | Navigate to the Flutter project directory |
| `flutter pub get` | Install dependencies |
| `flutter run` | Run the app on connected device/emulator |
| `flutter build apk --debug` | Build debug APK |
| `flutter build apk --release` | Build release APK |
| `flutter build apk --split-per-abi` | Build APKs split by ABI |
| `flutter doctor` | Verify Flutter environment setup |

**China Mirror Setup:**
```bash
# Windows (PowerShell)
$env:PUB_HOSTED_URL="https://pub.flutter-io.cn"
$env:FLUTTER_STORAGE_BASE_URL="https://storage.flutter-io.cn"

# macOS/Linux
export PUB_HOSTED_URL=https://pub.flutter-io.cn
export FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn
```

---

## Code Architecture

### Directory Structure

```
asset_manager_app/
└── lib/
    ├── main.dart                    # App entry point with bottom navigation
    ├── models/                      # Data models
    │   ├── account.dart             # Account model
    │   ├── saving_plan.dart         # SavingPlan + SavingRecord models
    │   └── transaction.dart         # Transaction + Category models
    ├── providers/                   # State management (ChangeNotifier)
    │   ├── account_provider.dart
    │   ├── saving_plan_provider.dart
    │   └── transaction_provider.dart
    ├── screens/                     # UI screens
    │   ├── home/                    # Home screen (total assets, recent transactions)
    │   ├── assets/                  # Account list and form
    │   ├── saving/                  # Saving plans, detail, and form
    │   └── transactions/            # Transaction list, add form, statistics
    ├── widgets/                     # Reusable UI components
    │   ├── charts/                  # Asset pie chart, category bar chart
    │   ├── account_card.dart
    │   ├── plan_card.dart
    │   ├── progress_bar.dart
    │   └── transaction_list.dart
    ├── services/                    # Business logic services
    │   ├── database_service.dart    # SQLite singleton (CRUD operations)
    │   └── notification_service.dart
    └── utils/
        ├── constants.dart           # App constants, default categories
        ├── colors.dart
        └── formats.dart
```

### Data Flow Pattern

```
UI Screens → Providers → DatabaseService → SQLite
     ↑            ↓            ↓
     └────────────┴────────────┘
        (notifyListeners updates UI)
```

### Database Schema

**Tables:**
- `accounts` - Account information (id, name, type, balance, color, icon, notes, sort_order)
- `saving_plans` - Saving goals (id, name, target_amount, current_amount, deadline, description, is_active)
- `saving_records` - Deposit history for plans (id, plan_id, amount, notes)
- `transactions` - Income/expense records (id, type, amount, category, account_id, transaction_date, notes)
- `categories` - Transaction categories (id, name, type, icon, color, is_default)

### Key Coding Patterns

**Models** (lib/models/):
- Use `copyWith()` for immutable updates
- `toMap()` / `fromMap()` for serialization
- Helper getters (e.g., `isIncome`, `progress`, `remainingDays`)

**Providers** (lib/providers/):
- Extend `ChangeNotifier`
- Call `notifyListeners()` after state changes
- Wrap DB operations in try/catch with debug prints

**DatabaseService** (lib/services/database_service.dart):
- Singleton pattern: `DatabaseService.instance`
- All CRUD methods are async
- On first launch, creates default categories and accounts (微信钱包, 支付宝, 现金)

---

## Important Notes

- The app uses Chinese for UI text, comments, and documentation
- Default expense categories: 餐饮, 交通, 购物, 娱乐, 医疗, 教育, 住房, 通讯, 其他
- Default income categories: 工资, 奖金, 投资, 兼职, 红包, 其他
- Saving plan reminders trigger 7 days before deadline
- Material Design 3 is enabled in the theme
- Bottom navigation has 4 tabs: 首页, 资产, 存钱, 记账
