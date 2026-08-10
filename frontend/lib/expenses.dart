import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/screens/chart_screen.dart';
import 'package:expense_tracker/screens/settings_screen.dart';
import 'package:expense_tracker/services/expense_api_service.dart';
import 'package:expense_tracker/widgets/chart/chart.dart';
import 'package:expense_tracker/widgets/expenses_list/expenses_list.dart';
import 'package:expense_tracker/widgets/main_drawer.dart';
import 'package:expense_tracker/widgets/new_expense.dart';
import 'package:flutter/material.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() {
    return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses> {
  final ExpenseApiService _apiService = ExpenseApiService();
  List<Expense> _registeredExpenses = [];
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadExpenses();
  }

  Future<void> _loadExpenses() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });
    try {
      final expenses = await _apiService.fetchExpenses();
      setState(() {
        _registeredExpenses = expenses;
        _isLoading = false;
      });
    } catch (_) {
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  void _setScreen(String identifier) async {
    Navigator.of(context).pop();
    if (identifier == 'Insights') {
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (ctx) => ChartScreen(expenses: _registeredExpenses),
        ),
      );
    } else if (identifier == 'settings') {
      await Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (ctx) => const SettingsScreen()));
    }
  }

  void _openAddExpenseOverlay() {
    showModalBottomSheet(
      useSafeArea: true,
      isScrollControlled: true,
      context: context,
      builder: (ctx) => NewExpense(onAddExpense: _addExpense),
    );
  }

  void _addExpense(Expense expense) async {
    try {
      final created = await _apiService.createExpense(expense);
      setState(() {
        _registeredExpenses.add(created);
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to add expense. Check your connection.'),
        ),
      );
    }
  }

  void _removeExpense(Expense expense) async {
    final expenseIndex = _registeredExpenses.indexOf(expense);

    setState(() {
      _registeredExpenses.remove(expense);
    });

    try {
      await _apiService.deleteExpense(expense.id);
    } catch (_) {
      // Delete failed server-side — put it back and inform the user.
      setState(() {
        _registeredExpenses.insert(expenseIndex, expense);
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to delete expense. Check your connection.'),
        ),
      );
      return;
    }

    if (!mounted) return;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        content: const Text('Expense Deleted'),
        action: SnackBarAction(
          label: 'undo',
          onPressed: () async {
            try {
              final restored = await _apiService.createExpense(expense);
              setState(() {
                _registeredExpenses.insert(expenseIndex, restored);
              });
            } catch (_) {
              // If undo fails, the expense just stays deleted — acceptable fallback.
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(context) {
    final width = MediaQuery.of(context).size.width;

    Widget mainContent = const Center(child: Text('No Expenses found'));

    if (_isLoading) {
      mainContent = const Center(child: CircularProgressIndicator());
    } else if (_hasError) {
      mainContent = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Could not load expenses.'),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _loadExpenses,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    } else if (_registeredExpenses.isNotEmpty) {
      mainContent = ExpensesList(
        expenses: _registeredExpenses,
        onRemoveExpense: _removeExpense,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker'),
        actions: [
          IconButton(
            onPressed: _openAddExpenseOverlay,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      drawer: MainDrawer(onSelectScreen: _setScreen),
      body: width < 600
          ? Column(
              children: [
                Chart(expenses: _registeredExpenses),
                Expanded(child: mainContent),
              ],
            )
          : Row(
              children: [
                Expanded(child: Chart(expenses: _registeredExpenses)),
                Expanded(child: mainContent),
              ],
            ),
    );
  }
}
