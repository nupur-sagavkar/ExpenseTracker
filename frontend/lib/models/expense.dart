import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

final formatter = DateFormat.yMd();
const uuid = Uuid();

enum Category {
  food,
  travel,
  leisure,
  work,
  groceries,
  rent,
  subscriptions,
  health,
  education,
  shopping,
  utilities,
  other,
}

const categoryIcons = {
  Category.food: Icons.lunch_dining,
  Category.travel: Icons.flight_takeoff,
  Category.leisure: Icons.movie,
  Category.work: Icons.work,
  Category.groceries: Icons.local_grocery_store,
  Category.rent: Icons.home,
  Category.subscriptions: Icons.subscriptions,
  Category.health: Icons.local_hospital,
  Category.education: Icons.school,
  Category.shopping: Icons.shopping_bag,
  Category.utilities: Icons.bolt,
  Category.other: Icons.more_horiz,
};

class Expense {
  Expense({
    String? id,
    required this.title,
    required this.amount,
    required this.category,
    this.customCategoryLabel,
    required this.date,
  }) : id = id ?? uuid.v4();

  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;
  final String? customCategoryLabel;

  // Returns the custom label if set, otherwise the category name capitalized.
  String get displayCategory {
    if (category == Category.other &&
        customCategoryLabel != null &&
        customCategoryLabel!.trim().isNotEmpty) {
      return customCategoryLabel!;
    }
    return category.name[0].toUpperCase() + category.name.substring(1);
  }

  String get formattedDate {
    return formatter.format(date);
  }
}

//For Chart
class ExpenseBucket {
  ExpenseBucket({required this.category, required this.expenses});

  ExpenseBucket.forCategory(List<Expense> allExpenses, this.category)
    : expenses = allExpenses
          .where((expense) => expense.category == category)
          .toList();

  final Category category;
  final List<Expense> expenses;

  double get totalExpenses {
    double sum = 0;
    for (final expense in expenses) {
      sum += expense.amount;
    }
    return sum;
  }
}
