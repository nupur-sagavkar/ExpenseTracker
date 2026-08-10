import 'dart:convert';

import 'package:expense_tracker/models/expense.dart';
import 'package:http/http.dart' as http;

class ExpenseApiService {
  // Replace with YOUR laptop's IP from earlier
  static const String _baseUrl = 'http://10.49.107.242:8080/api/expenses';

  Future<List<Expense>> fetchExpenses() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode != 200) {
      throw Exception('Failed to load expenses');
    }

    final List<dynamic> data = jsonDecode(response.body);
    return data.map((json) => _expenseFromJson(json)).toList();
  }

  Future<Expense> createExpense(Expense expense) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'title': expense.title,
        'amount': expense.amount,
        'category': expense.category.name.toUpperCase(),
        'customCategoryLabel': expense.customCategoryLabel,
        'date': expense.date.toIso8601String().split('T')[0],
      }),
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to create expense');
    }

    return _expenseFromJson(jsonDecode(response.body));
  }

  Future<void> deleteExpense(String backendId) async {
    final response = await http.delete(Uri.parse('$_baseUrl/$backendId'));

    if (response.statusCode != 204) {
      throw Exception('Failed to delete expense');
    }
  }

  Expense _expenseFromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'].toString(),
      title: json['title'],
      amount: (json['amount'] as num).toDouble(),
      category: Category.values.firstWhere(
        (c) => c.name.toUpperCase() == json['category'],
      ),
      customCategoryLabel: json['customCategoryLabel'],
      date: DateTime.parse(json['date']),
    );
  }
}
