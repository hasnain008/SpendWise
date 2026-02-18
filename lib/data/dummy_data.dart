import '../models/expense_model.dart';

const double dummyIncome = 50000.0;

final List<ExpenseModel> dummyExpenses = <ExpenseModel>[
  ExpenseModel(
    id: '1',
    title: 'Grocery Shopping',
    amount: 2450.0,
    category: 'Food',
    date: DateTime(2026, 2, 18),
  ),
  ExpenseModel(
    id: '2',
    title: 'Uber Ride',
    amount: 350.0,
    category: 'Transport',
    date: DateTime(2026, 2, 17),
  ),
  ExpenseModel(
    id: '3',
    title: 'Netflix Subscription',
    amount: 1100.0,
    category: 'Entertainment',
    date: DateTime(2026, 2, 16),
  ),
  ExpenseModel(
    id: '4',
    title: 'Electricity Bill',
    amount: 3200.0,
    category: 'Bills',
    date: DateTime(2026, 2, 15),
  ),
  ExpenseModel(
    id: '5',
    title: 'New Shoes',
    amount: 4500.0,
    category: 'Shopping',
    date: DateTime(2026, 2, 14),
  ),
  ExpenseModel(
    id: '6',
    title: 'Doctor Visit',
    amount: 1500.0,
    category: 'Health',
    date: DateTime(2026, 2, 13),
  ),
  ExpenseModel(
    id: '7',
    title: 'Online Course',
    amount: 2999.0,
    category: 'Education',
    date: DateTime(2026, 2, 12),
  ),
  ExpenseModel(
    id: '8',
    title: 'Restaurant Dinner',
    amount: 1800.0,
    category: 'Food',
    date: DateTime(2026, 2, 11),
  ),
];
