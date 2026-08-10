import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/utility/chart_colors.dart';
import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';

class ChartScreen extends StatelessWidget {
  const ChartScreen({super.key, required this.expenses});

  final List<Expense> expenses;

  List<ExpenseBucket> get _buckets {
    return [
      for (final category in Category.values)
        ExpenseBucket.forCategory(expenses, category),
    ]..sort((a, b) => b.totalExpenses.compareTo(a.totalExpenses));
  }

  double get _total {
    double sum = 0;
    for (final e in expenses) {
      sum += e.amount;
    }
    return sum;
  }

  // List<Color> _generatePalette(Color base, int count) {
  //   final hsl = HSLColor.fromColor(base);
  //   return [
  //     for (int i = 0; i < count; i++)
  //       HSLColor.fromAHSL(
  //         1.0,
  //         (hsl.hue + (360 / count) * i) % 360,
  //         0.55, // saturation — keep soft, not neon
  //         0.78, // lightness — similar softness to a "Container" color
  //       ).toColor(),
  //   ];
  // }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final buckets = _buckets.where((b) => b.totalExpenses > 0).toList();
    final total = _total;

    final colorList = buckets
        .map((bucket) => getCategoryColor(bucket.category, colorScheme.primary))
        .toList();

    if (buckets.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Spending by Category')),
        body: const Center(child: Text('No expenses to chart yet')),
      );
    }

    final dataMap = {
      for (final b in buckets) b.category.name.toUpperCase(): b.totalExpenses,
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Spending by Category')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            // Total spent summary
            Text(
              '\$${total.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.primary,
              ),
            ),
            Text(
              'Total spent across ${expenses.length} expense${expenses.length == 1 ? '' : 's'}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),

            // Highest category callout
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Highest: ${buckets.first.category.name.toUpperCase()} '
                '(\$${buckets.first.totalExpenses.toStringAsFixed(2)})',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: colorScheme.secondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 26),

            // Pie chart, themed
            PieChart(
              dataMap: dataMap,
              colorList: colorList,
              animationDuration: const Duration(milliseconds: 1000),
              chartLegendSpacing: 32,
              chartRadius: MediaQuery.of(context).size.width / 2,
              initialAngleInDegree: 0,
              chartType: ChartType.ring,
              ringStrokeWidth: 52,
              centerText: 'SPENDING',
              legendOptions: const LegendOptions(showLegends: false),
              chartValuesOptions: const ChartValuesOptions(
                showChartValueBackground: true,
                showChartValues: true,
                showChartValuesInPercentage: true,
                showChartValuesOutside: true,
                decimalPlaces: 2,
              ),
            ),
            const SizedBox(height: 24),

            // Breakdown list with amount + percentage per category
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Breakdown',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  for (int i = 0; i < buckets.length; i++)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: colorList[i],
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(buckets[i].category.name.toUpperCase()),
                          ),
                          Text(
                            '\$${buckets[i].totalExpenses.toStringAsFixed(2)}',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '(${(buckets[i].totalExpenses / total * 100).toStringAsFixed(0)}%)',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
