import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../models/account.dart';
import '../models/saving_plan.dart';
import '../models/transaction.dart' as app;
import '../models/transaction.dart' show Category;
import '../utils/constants.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, AppConstants.dbName);
    return await openDatabase(
      path,
      version: AppConstants.dbVersion,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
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
      )
    ''');

    await db.execute('''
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
      )
    ''');

    await db.execute('''
      CREATE TABLE saving_records (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        plan_id INTEGER NOT NULL,
        amount REAL NOT NULL,
        notes TEXT,
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (plan_id) REFERENCES saving_plans(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE transactions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        type TEXT NOT NULL,
        amount REAL NOT NULL,
        category TEXT NOT NULL,
        account_id INTEGER NOT NULL,
        transaction_date DATE NOT NULL,
        notes TEXT,
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
        updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (account_id) REFERENCES accounts(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE categories (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        type TEXT NOT NULL,
        icon TEXT,
        color TEXT,
        is_default BOOLEAN DEFAULT 0,
        sort_order INTEGER DEFAULT 0
      )
    ''');

    await _insertDefaultCategories(db);
    await _insertDefaultAccounts(db);
  }

  Future<void> _upgradeDB(Database db, int oldVersion, int newVersion) async {
  }

  Future<void> _insertDefaultCategories(Database db) async {
    for (var i = 0; i < AppConstants.defaultExpenseCategories.length; i++) {
      final category = AppConstants.defaultExpenseCategories[i];
      await db.insert('categories', {
        'name': category['name'],
        'type': 'expense',
        'icon': category['icon'],
        'color': category['color'],
        'is_default': 1,
        'sort_order': i,
      });
    }

    for (var i = 0; i < AppConstants.defaultIncomeCategories.length; i++) {
      final category = AppConstants.defaultIncomeCategories[i];
      await db.insert('categories', {
        'name': category['name'],
        'type': 'income',
        'icon': category['icon'],
        'color': category['color'],
        'is_default': 1,
        'sort_order': i,
      });
    }
  }

  Future<void> _insertDefaultAccounts(Database db) async {
    final defaultAccounts = [
      {
        'name': '微信钱包',
        'type': 'wechat',
        'balance': 0.0,
        'sort_order': 0,
      },
      {
        'name': '支付宝',
        'type': 'alipay',
        'balance': 0.0,
        'sort_order': 1,
      },
      {
        'name': '现金',
        'type': 'cash',
        'balance': 0.0,
        'sort_order': 2,
      },
    ];

    for (var account in defaultAccounts) {
      await db.insert('accounts', account);
    }
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }

  Future<int> insertAccount(Account account) async {
    final db = await instance.database;
    return await db.insert('accounts', account.toMap());
  }

  Future<int> updateAccount(Account account) async {
    final db = await instance.database;
    return await db.update(
      'accounts',
      account.toMap(),
      where: 'id = ?',
      whereArgs: [account.id],
    );
  }

  Future<int> deleteAccount(int id) async {
    final db = await instance.database;
    return await db.delete(
      'accounts',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<Account>> getAccounts() async {
    final db = await instance.database;
    final result = await db.query(
      'accounts',
      orderBy: 'sort_order ASC, id ASC',
    );
    return result.map((json) => Account.fromMap(json)).toList();
  }

  Future<Account?> getAccount(int id) async {
    final db = await instance.database;
    final result = await db.query(
      'accounts',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (result.isEmpty) return null;
    return Account.fromMap(result.first);
  }

  Future<int> insertSavingPlan(SavingPlan plan) async {
    final db = await instance.database;
    return await db.insert('saving_plans', plan.toMap());
  }

  Future<int> updateSavingPlan(SavingPlan plan) async {
    final db = await instance.database;
    return await db.update(
      'saving_plans',
      plan.toMap(),
      where: 'id = ?',
      whereArgs: [plan.id],
    );
  }

  Future<int> deleteSavingPlan(int id) async {
    final db = await instance.database;
    await db.delete(
      'saving_records',
      where: 'plan_id = ?',
      whereArgs: [id],
    );
    return await db.delete(
      'saving_plans',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<SavingPlan>> getSavingPlans() async {
    final db = await instance.database;
    final result = await db.query(
      'saving_plans',
      orderBy: 'is_active DESC, created_at DESC',
    );
    return result.map((json) => SavingPlan.fromMap(json)).toList();
  }

  Future<SavingPlan?> getSavingPlan(int id) async {
    final db = await instance.database;
    final result = await db.query(
      'saving_plans',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (result.isEmpty) return null;
    return SavingPlan.fromMap(result.first);
  }

  Future<int> insertSavingRecord(SavingRecord record) async {
    final db = await instance.database;
    return await db.insert('saving_records', record.toMap());
  }

  Future<List<SavingRecord>> getSavingRecords(int planId) async {
    final db = await instance.database;
    final result = await db.query(
      'saving_records',
      where: 'plan_id = ?',
      whereArgs: [planId],
      orderBy: 'created_at DESC',
    );
    return result.map((json) => SavingRecord.fromMap(json)).toList();
  }

  Future<int> insertTransaction(app.Transaction transaction) async {
    final db = await instance.database;
    return await db.insert('transactions', transaction.toMap());
  }

  Future<int> updateTransaction(app.Transaction transaction) async {
    final db = await instance.database;
    return await db.update(
      'transactions',
      transaction.toMap(),
      where: 'id = ?',
      whereArgs: [transaction.id],
    );
  }

  Future<int> deleteTransaction(int id) async {
    final db = await instance.database;
    return await db.delete(
      'transactions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<app.Transaction>> getTransactions({
    String? type,
    DateTime? startDate,
    DateTime? endDate,
    int? limit,
  }) async {
    final db = await instance.database;
    String whereClause = '1=1';
    List<dynamic> whereArgs = [];

    if (type != null) {
      whereClause += ' AND type = ?';
      whereArgs.add(type);
    }

    if (startDate != null) {
      whereClause += ' AND transaction_date >= ?';
      whereArgs.add(startDate.toIso8601String().split('T')[0]);
    }

    if (endDate != null) {
      whereClause += ' AND transaction_date <= ?';
      whereArgs.add(endDate.toIso8601String().split('T')[0]);
    }

    final result = await db.query(
      'transactions',
      where: whereClause,
      whereArgs: whereArgs.isNotEmpty ? whereArgs : null,
      orderBy: 'transaction_date DESC, created_at DESC',
      limit: limit,
    );
    return result.map((json) => app.Transaction.fromMap(json)).toList();
  }

  Future<List<Category>> getCategories(String type) async {
    final db = await instance.database;
    final result = await db.query(
      'categories',
      where: 'type = ?',
      whereArgs: [type],
      orderBy: 'sort_order ASC, id ASC',
    );
    return result.map((json) => Category.fromMap(json)).toList();
  }
}
