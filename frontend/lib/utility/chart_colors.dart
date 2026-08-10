import 'package:expense_tracker/models/expense.dart';
import 'package:flutter/material.dart';

/// Generates a consistent color palette for all expense categories.
///
/// The order of colors always matches the order of Category.values,
/// ensuring that every category has the same color across all charts.
List<Color> generateCategoryPalette(Color baseColor) {
  final hsl = HSLColor.fromColor(baseColor);

  return List.generate(
    Category.values.length,
    (index) => HSLColor.fromAHSL(
      1.0,
      (hsl.hue + (360 / Category.values.length) * index) % 360,
      0.55, // Saturation
      0.78, // Lightness
    ).toColor(),
  );
}

/// Returns the color assigned to a specific category.
Color getCategoryColor(Category category, Color baseColor) {
  final colors = generateCategoryPalette(baseColor);
  return colors[Category.values.indexOf(category)];
}
