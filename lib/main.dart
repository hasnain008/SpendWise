import 'package:flutter/material.dart';

import 'models/expense_model.dart';
import 'screens/add_expense_screen.dart';
import 'screens/add_income_screen.dart';
import 'screens/home_screen.dart';
import 'screens/insights_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/transaction_screen.dart';
import 'utils/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void _toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SpendWise',
      theme: appLightTheme,
      darkTheme: appDarkTheme,
      themeMode: _themeMode,
      home: SpendWiseRoot(
        isDarkMode: _themeMode == ThemeMode.dark,
        onThemeChanged: _toggleTheme,
      ),
    );
  }
}

class SpendWiseRoot extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const SpendWiseRoot({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<SpendWiseRoot> createState() => _SpendWiseRootState();
}

class _SpendWiseRootState extends State<SpendWiseRoot> {
  final List<ExpenseModel> _expenses = <ExpenseModel>[];
  double _income = 0;
  int _selectedIndex = 0;

  void _addExpense(ExpenseModel expense) {
    setState(() {
      _expenses.insert(0, expense);
    });
  }

  void _deleteExpense(String id) {
    setState(() {
      _expenses.removeWhere((expense) => expense.id == id);
    });
  }

  void _addIncome(double amount) {
    setState(() {
      _income += amount;
    });
  }

  Future<void> _openAddIncome() async {
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 280),
        pageBuilder: (context, animation, secondaryAnimation) => FadeTransition(
          opacity: animation,
          child: AddIncomeScreen(onAddIncome: _addIncome),
        ),
      ),
    );
  }

  Future<void> _openAddExpense() async {
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 280),
        pageBuilder: (context, animation, secondaryAnimation) => FadeTransition(
          opacity: animation,
          child: AddExpenseScreen(onAddExpense: _addExpense),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(
        expenses: _expenses,
        income: _income,
        onAddExpense: _openAddExpense,
        onAddIncome: _openAddIncome,
        onDeleteExpense: _deleteExpense,
      ),
      TransactionScreen(expenses: _expenses, onDeleteExpense: _deleteExpense),
      InsightsScreen(expenses: _expenses),
      ProfileScreen(
        isDarkMode: widget.isDarkMode,
        onThemeChanged: widget.onThemeChanged,
      ),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: KeyedSubtree(
          key: ValueKey<int>(_selectedIndex),
          child: screens[_selectedIndex],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_rounded),
            label: 'Transactions',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.insights_rounded),
            label: 'Insights',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
      floatingActionButton: _selectedIndex == 0 || _selectedIndex == 1
          ? FloatingActionButton(
              onPressed: _openAddExpense,
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}
