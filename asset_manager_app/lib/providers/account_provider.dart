import 'package:flutter/foundation.dart';
import '../models/account.dart';
import '../services/database_service.dart';

class AccountProvider extends ChangeNotifier {
  List<Account> _accounts = [];
  bool _isLoading = false;

  List<Account> get accounts => _accounts;
  bool get isLoading => _isLoading;

  double get totalBalance {
    return _accounts.fold(0.0, (sum, account) => sum + account.balance);
  }

  Future<void> loadAccounts() async {
    _isLoading = true;
    notifyListeners();

    try {
      _accounts = await DatabaseService.instance.getAccounts();
    } catch (e) {
      if (kDebugMode) {
        print('加载账户失败: $e');
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addAccount(Account account) async {
    try {
      final id = await DatabaseService.instance.insertAccount(account);
      final newAccount = account.copyWith(id: id);
      _accounts.add(newAccount);
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('添加账户失败: $e');
      }
      rethrow;
    }
  }

  Future<void> updateAccount(Account account) async {
    try {
      await DatabaseService.instance.updateAccount(account);
      final index = _accounts.indexWhere((a) => a.id == account.id);
      if (index != -1) {
        _accounts[index] = account;
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        print('更新账户失败: $e');
      }
      rethrow;
    }
  }

  Future<void> deleteAccount(int id) async {
    try {
      await DatabaseService.instance.deleteAccount(id);
      _accounts.removeWhere((a) => a.id == id);
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('删除账户失败: $e');
      }
      rethrow;
    }
  }

  Future<void> updateAccountBalance(int accountId, double amount) async {
    try {
      final account = _accounts.firstWhere((a) => a.id == accountId);
      final updatedAccount = account.copyWith(
        balance: account.balance + amount,
      );
      await updateAccount(updatedAccount);
    } catch (e) {
      if (kDebugMode) {
        print('更新账户余额失败: $e');
      }
      rethrow;
    }
  }

  Account? getAccountById(int id) {
    try {
      return _accounts.firstWhere((a) => a.id == id);
    } catch (e) {
      return null;
    }
  }
}
