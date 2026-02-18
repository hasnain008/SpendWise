import 'package:flutter/material.dart';

import '../models/expense_model.dart';
import '../utils/currency.dart';
import '../utils/theme.dart';
import '../widgets/chart_widget.dart';

class InsightsScreen extends StatelessWidget {
  final List<ExpenseModel> expenses;

  const InsightsScreen({super.key, required this.expenses});

  double get _totalSpent => expenses.fold(0, (sum, e) => sum + e.amount);

  Map<String, double> get _totalsByCategory {
    final Map<String, double> totals = <String, double>{};
    for (final expense in expenses) {
      totals[expense.category] = (totals[expense.category] ?? 0) + expense.amount;
    }
    return totals;
  }

  String get _topCategory {
    if (expenses.isEmpty) {
      return 'N/A';
    }
    final entries = _totalsByCategory.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return entries.first.key;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
        children: [
          Text(
            'Insights',
            style: TextStyle(
              color: appTextPrimary(context),
              fontSize: 26,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _InsightTile(
                  label: 'Total Spent',
                  value: formatPkr(_totalSpent),
                  color: kExpenseColor,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _InsightTile(
                  label: 'Top Category',
                  value: _topCategory,
                  color: kPrimaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: appCardColor(context),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: appDividerColor(context)),
            ),
            child: expenses.isEmpty
                ? SizedBox(
                    height: 220,
                    child: Center(
                      child: Text(
                        'Add expenses to view category insights.',
                        style: TextStyle(color: appTextSecondary(context)),
                      ),
                    ),
                  )
                : SpendingBarChart(expenses: expenses),
          ),
        ],
      ),
    );
  }
}

class _InsightTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _InsightTile({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: appCardColor(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: appDividerColor(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: appTextSecondary(context),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: color,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
