import 'package:flutter/material.dart';

class ExpenseModel {
  final String id;
  final String title;
  final double amount;
  final String category;
  final DateTime date;

  const ExpenseModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  });
}

const List<String> expenseCategories = <String>[
  'Food',
  'Transport',
  'Shopping',
  'Health',
  'Entertainment',
  'Bills',
  'Education',
  'Other',
];

const Map<String, IconData> categoryIcons = <String, IconData>{
  'Food': Icons.restaurant_rounded,
  'Transport': Icons.directions_car_filled_rounded,
  'Shopping': Icons.shopping_bag_rounded,
  'Health': Icons.local_hospital_rounded,
  'Entertainment': Icons.movie_rounded,
  'Bills': Icons.receipt_long_rounded,
  'Education': Icons.school_rounded,
  'Other': Icons.category_rounded,
};
