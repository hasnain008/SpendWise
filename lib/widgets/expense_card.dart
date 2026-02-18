import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/expense_model.dart';
import '../utils/currency.dart';
import '../utils/theme.dart';

class ExpenseCard extends StatelessWidget {
  final ExpenseModel expense;
  final VoidCallback? onDelete;

  const ExpenseCard({super.key, required this.expense, this.onDelete});

  @override
  Widget build(BuildContext context) {
    final Color color = categoryColors[expense.category] ?? kPrimaryColor;
    final IconData icon = categoryIcons[expense.category] ?? Icons.category;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: appCardColor(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: appDividerColor(context)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(
          expense.title,
          style: TextStyle(
            color: appTextPrimary(context),
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            '${expense.category}  •  ${DateFormat('dd MMM yyyy').format(expense.date)}',
            style: TextStyle(color: appTextSecondary(context), fontSize: 12),
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              formatPkr(expense.amount),
              style: const TextStyle(
                color: kExpenseColor,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (onDelete != null) ...<Widget>[
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.delete_outline, size: 20),
                color: appTextSecondary(context),
                onPressed: onDelete,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
