import 'package:flutter/foundation.dart';
import '../models/transaction.dart' as app;
import '../services/database_service.dart' as db;

class TransactionProvider extends ChangeNotifier {
  List<app.Transaction> _transactions = [];
  List<app.Category> _expenseCategories = [];
  List<app.Category> _incomeCategories = [];
  bool _isLoading = false;

  List<app.Transaction> get transactions => _transactions;
  List<app.Category> get expenseCategories => _expenseCategories;
  List<app.Category> get incomeCategories => _incomeCategories;
  bool get isLoading => _isLoading;

  double get totalIncome {
    return _transactions
        .where((t) => t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double get totalExpense {
    return _transactions
        .where((t) => t.isExpense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double get balance => totalIncome - totalExpense;

  Future<void> loadAll() async {
    await Future.wait([
      loadTransactions(),
      loadCategories(),
    ]);
  }

  Future<void> loadTransactions({
    String? type,
    DateTime? startDate,
    DateTime? endDate,
    int? limit,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      _transactions = await db.DatabaseService.instance.getTransactions(
        type: type,
        startDate: startDate,
        endDate: endDate,
        limit: limit,
      );
    } catch (e) {
      if (kDebugMode) {
        print('加载交易记录失败: $e');
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadCategories() async {
    try {
      _expenseCategories =
          await db.DatabaseService.instance.getCategories('expense');
      _incomeCategories =
          await db.DatabaseService.instance.getCategories('income');
    } catch (e) {
      if (kDebugMode) {
        print('加载类别失败: $e');
      }
    }
    notifyListeners();
  }

  Future<void> addTransaction(app.Transaction transaction) async {
    try {
      final id = await db.DatabaseService.instance.insertTransaction(transaction);
      final newTransaction = transaction.copyWith(id: id);
      _transactions.insert(0, newTransaction);
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('添加交易记录失败: $e');
      }
      rethrow;
    }
  }

  Future<void> updateTransaction(app.Transaction transaction) async {
    try {
      await db.DatabaseService.instance.updateTransaction(transaction);
      final index = _transactions.indexWhere((t) => t.id == transaction.id);
      if (index != -1) {
        _transactions[index] = transaction;
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        print('更新交易记录失败: $e');
      }
      rethrow;
    }
  }

  Future<void> deleteTransaction(int id) async {
    try {
      await db.DatabaseService.instance.deleteTransaction(id);
      _transactions.removeWhere((t) => t.id == id);
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('删除交易记录失败: $e');
      }
      rethrow;
    }
  }

  app.Category? getCategoryByName(String name, String type) {
    final categories = type == 'expense' ? _expenseCategories : _incomeCategories;
    try {
      return categories.firstWhere((c) => c.name == name);
    } catch (e) {
      return null;
    }
  }

  Map<String, double> getCategoryTotals(String type, {DateTime? startDate, DateTime? endDate}) {
    final filteredTransactions = _transactions.where((t) {
      if (t.type != type) return false;
      if (startDate != null && t.transactionDate.isBefore(startDate)) return false;
      if (endDate != null && t.transactionDate.isAfter(endDate)) return false;
      return true;
    }).toList();

    final Map<String, double> totals = {};
    for (var transaction in filteredTransactions) {
      totals[transaction.category] = (totals[transaction.category] ?? 0) + transaction.amount;
    }
    return totals;
  }

  List<app.Transaction> getRecentTransactions(int limit) {
    return _transactions.take(limit).toList();
  }
}
