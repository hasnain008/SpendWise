import 'package:flutter/material.dart';

import '../models/expense_model.dart';
import '../utils/currency.dart';
import '../utils/theme.dart';
import '../widgets/expense_card.dart';

class TransactionScreen extends StatefulWidget {
  final List<ExpenseModel> expenses;
  final ValueChanged<String> onDeleteExpense;

  const TransactionScreen({
    super.key,
    required this.expenses,
    required this.onDeleteExpense,
  });

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  String _search = '';
  String _selectedCategory = 'All';

  List<String> get _filters => <String>['All', ...expenseCategories];

  List<ExpenseModel> get _visibleExpenses {
    List<ExpenseModel> result = List<ExpenseModel>.from(widget.expenses);

    if (_selectedCategory != 'All') {
      result = result.where((e) => e.category == _selectedCategory).toList();
    }
    if (_search.isNotEmpty) {
      result = result
          .where((e) => e.title.toLowerCase().contains(_search.toLowerCase()))
          .toList();
    }
    result.sort((a, b) => b.date.compareTo(a.date));
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final List<ExpenseModel> expenses = _visibleExpenses;
    final double total = expenses.fold(0, (sum, e) => sum + e.amount);

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Transactions',
                  style: TextStyle(
                    color: appTextPrimary(context),
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  style: TextStyle(color: appTextPrimary(context)),
                  decoration: const InputDecoration(
                    hintText: 'Search by title...',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                  onChanged: (value) => setState(() => _search = value),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 34,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (_, index) {
                      final String filter = _filters[index];
                      final bool selected = filter == _selectedCategory;
                      final Color color = filter == 'All'
                          ? kPrimaryColor
                          : (categoryColors[filter] ?? kPrimaryColor);

                      return InkWell(
                        onTap: () => setState(() => _selectedCategory = filter),
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? color.withValues(alpha: 0.2)
                                : appCardColor(context),
                            border: Border.all(
                              color: selected ? color : appDividerColor(context),
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            filter,
                            style: TextStyle(
                              color: selected ? color : appTextSecondary(context),
                              fontSize: 12,
                              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemCount: _filters.length,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: appCardColor(context),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: appDividerColor(context)),
                  ),
                  child: Text(
                    '${expenses.length} item(s) • Total: ${formatPkr(total)}',
                    style: TextStyle(color: appTextSecondary(context), fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: expenses.isEmpty
                ? Center(
                    child: Text(
                      'No transactions found.',
                      style: TextStyle(color: appTextSecondary(context)),
                    ),
                  )
                : ListView.builder(
                    itemCount: expenses.length,
                    padding: const EdgeInsets.only(bottom: 80),
                    itemBuilder: (_, index) {
                      return Dismissible(
                        key: Key(expenses[index].id),
                        direction: DismissDirection.endToStart,
                        onDismissed: (_) => widget.onDeleteExpense(expenses[index].id),
                        background: Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: kExpenseColor.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 18),
                          child: const Icon(Icons.delete_outline, color: kExpenseColor),
                        ),
                        child: ExpenseCard(
                          expense: expenses[index],
                          onDelete: () => widget.onDeleteExpense(expenses[index].id),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
