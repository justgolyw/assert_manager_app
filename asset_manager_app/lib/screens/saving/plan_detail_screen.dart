import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/saving_plan.dart';
import '../../providers/saving_plan_provider.dart';
import '../../utils/colors.dart';
import '../../utils/formats.dart';
import '../../widgets/progress_bar.dart';

class PlanDetailScreen extends StatefulWidget {
  final SavingPlan plan;

  const PlanDetailScreen({super.key, required this.plan});

  @override
  State<PlanDetailScreen> createState() => _PlanDetailScreenState();
}

class _PlanDetailScreenState extends State<PlanDetailScreen> {
  List<SavingRecord> _records = [];
  bool _isLoading = false;
  SavingPlan? _currentPlan;

  @override
  void initState() {
    super.initState();
    _currentPlan = widget.plan;
    _loadRecords();
  }

  Future<void> _loadRecords() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final provider = Provider.of<SavingPlanProvider>(context, listen: false);
      
      // 先加载记录
      final records = await provider.getRecords(widget.plan.id!);

      // 然后刷新计划数据，确保最新
      await provider.loadPlans();
      
      // 获取最新的计划数据
      final updatedPlan = provider.getPlanById(widget.plan.id!);
      if (updatedPlan != null) {
        setState(() {
          _currentPlan = updatedPlan;
          _records = records;
          _isLoading = false;
        });
      } else {
        setState(() {
          _records = records;
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      print('加载数据失败: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        title: Text(
          _currentPlan?.name ?? widget.plan.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProgressCard(),
            const SizedBox(height: 20),
            _buildStats(),
            const SizedBox(height: 20),
            _buildAddMoneyButton(),
            const SizedBox(height: 24),
            _buildRecordsSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressCard() {
    final plan = _currentPlan ?? widget.plan;
    final isCompleted = plan.isCompleted;
    final isOverdue = plan.isOverdue;

    String _formatAmount(double amount) {
      final formatted = AppFormats.formatAmount(amount);
      final parts = formatted.split('¥');
      if (parts.length == 2) {
        final numberPart = parts[1].trim();
        if (numberPart.length > 8) {
          final midPoint = (numberPart.length / 2).floor();
          return '¥${numberPart.substring(0, midPoint)}\n${numberPart.substring(midPoint)}';
        }
      }
      return formatted;
    }

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isCompleted
              ? [AppColors.success, AppColors.success.withOpacity(0.8)]
              : isOverdue
                  ? [AppColors.error, AppColors.error.withOpacity(0.8)]
                  : [AppColors.primary, AppColors.primaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: isCompleted
                ? AppColors.success.withOpacity(0.3)
                : isOverdue
                    ? AppColors.error.withOpacity(0.3)
                    : AppColors.primary.withOpacity(0.3),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (plan.description != null && plan.description!.isNotEmpty) ...[
            Text(
              plan.description!,
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 16),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '目标',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _formatAmount(plan.targetAmount),
                      textAlign: TextAlign.left,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      '已存',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _formatAmount(plan.currentAmount),
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ProgressBar(
            progress: plan.progress,
            height: 12,
            progressColor: Colors.white,
            backgroundColor: Colors.white.withOpacity(0.3),
            showPercentage: true,
            percentageStyle: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStats() {
    final plan = _currentPlan ?? widget.plan;
    
    String _formatAmount(double amount) {
      final formatted = AppFormats.formatAmount(amount);
      final parts = formatted.split('¥');
      if (parts.length == 2) {
        final numberPart = parts[1].trim();
        if (numberPart.length > 8) {
          final midPoint = (numberPart.length / 2).floor();
          return '¥${numberPart.substring(0, midPoint)}\n${numberPart.substring(midPoint)}';
        }
      }
      return formatted;
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  icon: Icons.access_time,
                  label: '剩余天数',
                  value: plan.isCompleted
                      ? '已完成'
                      : '${plan.remainingDays.abs()}天',
                  valueColor: plan.isCompleted
                      ? AppColors.success
                      : plan.isOverdue
                          ? AppColors.error
                          : plan.remainingDays <= 7
                              ? AppColors.warning
                              : AppColors.textPrimary,
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: AppColors.textLight.withOpacity(0.3),
              ),
              Expanded(
                child: _buildStatItem(
                  icon: Icons.money_off,
                  label: '还差金额',
                  value: plan.isCompleted
                      ? '¥0.00'
                      : _formatAmount(plan.remainingAmount),
                  valueColor: plan.isCompleted ? AppColors.success : AppColors.error,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  icon: Icons.date_range,
                  label: '截止日期',
                  value: AppFormats.formatDate(plan.deadline),
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: AppColors.textLight.withOpacity(0.3),
              ),
              Expanded(
                child: _buildStatItem(
                  icon: Icons.receipt_long,
                  label: '存入次数',
                  value: '${_records.length}次',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          size: 20,
          color: AppColors.textSecondary,
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: valueColor ?? AppColors.textPrimary,
            height: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _buildAddMoneyButton() {
    final plan = _currentPlan ?? widget.plan;
    
    if (plan.isCompleted) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.success.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.success.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle,
              color: AppColors.success,
              size: 28,
            ),
            const SizedBox(width: 12),
            Text(
              '恭喜！目标已完成 🎉',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.success,
              ),
            ),
          ],
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        onPressed: () => _showAddMoneyDialog(),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          '存入金额',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildRecordsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '存入记录',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _records.isEmpty
                ? Container(
                    padding: const EdgeInsets.all(40),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.history,
                            size: 48,
                            color: AppColors.textLight,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            '暂无存入记录',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _records.length,
                    itemBuilder: (context, index) {
                      final record = _records[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: AppColors.success.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.add,
                                color: AppColors.success,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '存入 ${AppFormats.formatCurrency(record.amount)}',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  if (record.notes != null && record.notes!.isNotEmpty) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      record.notes!,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            if (record.createdAt != null)
                              Text(
                                AppFormats.formatRelativeTime(record.createdAt!),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textLight,
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
      ],
    );
  }

  void _showAddMoneyDialog() {
    final amountController = TextEditingController();
    final notesController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('存入金额'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: amountController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: '存入金额',
                  prefixText: '¥ ',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请输入金额';
                  }
                  if (double.tryParse(value) == null) {
                    return '请输入有效的数字';
                  }
                  if (double.parse(value) <= 0) {
                    return '金额必须大于0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: notesController,
                decoration: InputDecoration(
                  labelText: '备注（可选）',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (formKey.currentState!.validate()) {
                final amount = double.parse(amountController.text);
                final notes = notesController.text.trim().isEmpty
                    ? null
                    : notesController.text.trim();

                await Provider.of<SavingPlanProvider>(context, listen: false)
                    .addToPlan(widget.plan.id!, amount, notes);

                Navigator.pop(context);

                // 刷新页面数据
                setState(() {});
                await _loadRecords();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('确认存入'),
          ),
        ],
      ),
    );
  }
}
