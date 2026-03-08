import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../models/account.dart';
import '../../utils/colors.dart';
import '../../utils/formats.dart';

class AssetPieChart extends StatelessWidget {
  final List<Account> accounts;
  final double? height;

  const AssetPieChart({
    super.key,
    required this.accounts,
    this.height = 200,
  });

  @override
  Widget build(BuildContext context) {
    final validAccounts = accounts.where((a) => a.balance > 0).toList();
    if (validAccounts.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.pie_chart,
                size: 48,
                color: AppColors.textLight,
              ),
              const SizedBox(height: 12),
              Text(
                '暂无资产数据',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        SizedBox(
          height: height,
          child: PieChart(
            PieChartData(
              sections: _buildSections(validAccounts),
              sectionsSpace: 2,
              centerSpaceRadius: 50,
              pieTouchData: PieTouchData(
                touchCallback: (FlTouchEvent event, pieTouchResponse) {},
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        _buildLegend(validAccounts),
      ],
    );
  }

  List<PieChartSectionData> _buildSections(List<Account> accounts) {
    final total = accounts.fold(0.0, (sum, a) => sum + a.balance);
    return List.generate(accounts.length, (index) {
      final account = accounts[index];
      final percentage = account.balance / total;
      final color = _getAccountColor(account);
      
      return PieChartSectionData(
        color: color,
        value: account.balance,
        title: '${(percentage * 100).toStringAsFixed(0)}%',
        radius: 60,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          shadows: [Shadow(color: Colors.black45, blurRadius: 2)],
        ),
      );
    });
  }

  Widget _buildLegend(List<Account> accounts) {
    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: accounts.map((account) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: _getAccountColor(account),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              account.name,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  Color _getAccountColor(Account account) {
    if (account.color != null) {
      final colorInt = AppFormats.colorFromString(account.color);
      if (colorInt != null) {
        return Color(colorInt);
      }
    }
    final index = accounts.indexOf(account);
    return AppColors.chartColors[index % AppColors.chartColors.length];
  }
}
