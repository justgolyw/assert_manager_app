import 'package:flutter/foundation.dart';
import '../models/saving_plan.dart';
import '../services/database_service.dart';
import '../services/notification_service.dart';

class SavingPlanProvider extends ChangeNotifier {
  List<SavingPlan> _plans = [];
  bool _isLoading = false;

  List<SavingPlan> get plans => _plans;
  bool get isLoading => _isLoading;

  List<SavingPlan> get activePlans =>
      _plans.where((plan) => plan.isActive && !plan.isCompleted).toList();

  List<SavingPlan> get completedPlans =>
      _plans.where((plan) => plan.isCompleted).toList();

  Future<void> loadPlans() async {
    _isLoading = true;
    notifyListeners();

    try {
      _plans = await DatabaseService.instance.getSavingPlans();
    } catch (e) {
      if (kDebugMode) {
        print('加载存钱计划失败: $e');
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<int> addPlanWithId(SavingPlan plan) async {
    try {
      final id = await DatabaseService.instance.insertSavingPlan(plan);
      final newPlan = plan.copyWith(id: id);
      _plans.insert(0, newPlan);
      
      await NotificationService.instance.scheduleSavingPlanReminder(
        planId: id,
        planName: plan.name,
        deadline: plan.deadline,
        currentAmount: plan.currentAmount,
        targetAmount: plan.targetAmount,
      );
      
      notifyListeners();
      return id;
    } catch (e) {
      if (kDebugMode) {
        print('添加存钱计划失败: $e');
      }
      rethrow;
    }
  }

  Future<void> addPlan(SavingPlan plan) async {
    try {
      final id = await DatabaseService.instance.insertSavingPlan(plan);
      final newPlan = plan.copyWith(id: id);
      _plans.insert(0, newPlan);
      
      await NotificationService.instance.scheduleSavingPlanReminder(
        planId: id,
        planName: plan.name,
        deadline: plan.deadline,
        currentAmount: plan.currentAmount,
        targetAmount: plan.targetAmount,
      );
      
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('添加存钱计划失败: $e');
      }
      rethrow;
    }
  }

  Future<void> updatePlan(SavingPlan plan) async {
    try {
      await DatabaseService.instance.updateSavingPlan(plan);
      final index = _plans.indexWhere((p) => p.id == plan.id);
      if (index != -1) {
        _plans[index] = plan;
        
        await NotificationService.instance.cancelSavingPlanReminders(plan.id!);
        if (plan.isActive && !plan.isCompleted) {
          await NotificationService.instance.scheduleSavingPlanReminder(
            planId: plan.id!,
            planName: plan.name,
            deadline: plan.deadline,
            currentAmount: plan.currentAmount,
            targetAmount: plan.targetAmount,
          );
        }
        
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        print('更新存钱计划失败: $e');
      }
      rethrow;
    }
  }

  Future<void> deletePlan(int id) async {
    try {
      await NotificationService.instance.cancelSavingPlanReminders(id);
      await DatabaseService.instance.deleteSavingPlan(id);
      _plans.removeWhere((p) => p.id == id);
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('删除存钱计划失败: $e');
      }
      rethrow;
    }
  }

  Future<void> addToPlan(int planId, double amount, String? notes) async {
    try {
      final plan = _plans.firstWhere((p) => p.id == planId);
      final updatedPlan = plan.copyWith(
        currentAmount: plan.currentAmount + amount,
      );
      
      final record = SavingRecord(
        planId: planId,
        amount: amount,
        notes: notes,
      );
      await DatabaseService.instance.insertSavingRecord(record);
      
      await updatePlan(updatedPlan);
    } catch (e) {
      if (kDebugMode) {
        print('存入金额失败: $e');
      }
      rethrow;
    }
  }

  Future<List<SavingRecord>> getRecords(int planId) async {
    try {
      return await DatabaseService.instance.getSavingRecords(planId);
    } catch (e) {
      if (kDebugMode) {
        print('获取存钱记录失败: $e');
      }
      return [];
    }
  }

  SavingPlan? getPlanById(int id) {
    try {
      return _plans.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
}
