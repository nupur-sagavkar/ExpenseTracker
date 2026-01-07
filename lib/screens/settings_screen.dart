import 'package:expense_tracker/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(themeProvider);
    final toggleTheme = ref.read(themeProvider.notifier).toggleTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SwitchListTile(
        title: const Text('Switch Theme'),
        subtitle: const Text('Toggle between light and dark theme'),
        value: isDarkMode,
        onChanged: (_) => toggleTheme(),
      ),
    );
  }
}
