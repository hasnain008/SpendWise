import 'package:flutter/material.dart';

import '../models/expense_model.dart';
import '../utils/currency.dart';
import '../utils/theme.dart';
import '../widgets/chart_widget.dart';
import '../widgets/expense_card.dart';

class HomeScreen extends StatelessWidget {
  final List<ExpenseModel> expenses;
  final double income;
  final VoidCallback onAddExpense;
  final VoidCallback onAddIncome;
  final ValueChanged<String> onDeleteExpense;

  const HomeScreen({
    super.key,
    required this.expenses,
    required this.income,
    required this.onAddExpense,
    required this.onAddIncome,
    required this.onDeleteExpense,
  });

  double get totalExpenses => expenses.fold(0, (sum, e) => sum + e.amount);
  double get balance => income - totalExpenses;

  List<ExpenseModel> get recentExpenses {
    final List<ExpenseModel> sorted = List<ExpenseModel>.from(expenses)
      ..sort((a, b) => b.date.compareTo(a.date));
    return sorted.take(5).toList();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SpendWise',
                    style: TextStyle(
                      color: appTextPrimary(context),
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _BalanceCard(
                    balance: balance,
                    income: income,
                    totalExpenses: totalExpenses,
                    onAddIncome: onAddIncome,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Spending Overview',
                    style: TextStyle(
                      color: appTextPrimary(context),
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: appCardColor(context),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: appDividerColor(context)),
                    ),
                    padding: const EdgeInsets.all(14),
                    child: expenses.isEmpty
                        ? SizedBox(
                            height: 160,
                            child: Center(
                              child: Text(
                                'No expenses yet. Tap + to add one.',
                                style: TextStyle(
                                  color: appTextSecondary(context),
                                ),
                              ),
                            ),
                          )
                        : SpendingPieChart(expenses: expenses),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Recent Transactions',
                        style: TextStyle(
                          color: appTextPrimary(context),
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Last 5',
                        style: TextStyle(color: appTextSecondary(context)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (recentExpenses.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(28),
                child: Center(
                  child: Text(
                    'No transactions yet.',
                    style: TextStyle(color: appTextSecondary(context)),
                  ),
                ),
              ),
            )
          else
            SliverList.builder(
              itemCount: recentExpenses.length,
              itemBuilder: (_, index) {
                return ExpenseCard(
                  expense: recentExpenses[index],
                  onDelete: () => onDeleteExpense(recentExpenses[index].id),
                );
              },
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }
}

class _BalanceCard extends StatelessWidget {
  final double balance;
  final double income;
  final double totalExpenses;
  final VoidCallback onAddIncome;

  const _BalanceCard({
    required this.balance,
    required this.income,
    required this.totalExpenses,
    required this.onAddIncome,
  });

  @override
  Widget build(BuildContext context) {
    final double spentPercent = income > 0
        ? (totalExpenses / income).clamp(0, 1)
        : 0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFF3A47D5), Color(0xFF6B74FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Total Balance',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 6),
          Text(
            formatPkr(balance),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 30,
            ),
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              minHeight: 7,
              value: spentPercent,
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation(kAccentColor),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            '${(spentPercent * 100).toStringAsFixed(0)}% of income spent',
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: onAddIncome,
              icon: const Icon(
                Icons.add_circle_outline_rounded,
                color: Colors.white,
              ),
              label: const Text(
                'Add Income',
                style: TextStyle(color: Colors.white),
              ),
              style: TextButton.styleFrom(
                backgroundColor: Colors.white24,
                foregroundColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _StatItem(
                  label: 'Income',
                  value: formatPkr(income),
                  color: kIncomeColor,
                  icon: Icons.arrow_downward_rounded,
                ),
              ),
              Container(width: 1, height: 36, color: Colors.white24),
              Expanded(
                child: _StatItem(
                  label: 'Expense',
                  value: formatPkr(totalExpenses),
                  color: kExpenseColor,
                  icon: Icons.arrow_upward_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _StatItem({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
