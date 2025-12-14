import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_test/provider/theme_provider.dart';

class ThemeModeScreen extends StatefulWidget {
  const ThemeModeScreen({super.key});

  @override
  State<ThemeModeScreen> createState() => _ThemeModeScreenState();
}

class _ThemeModeScreenState extends State<ThemeModeScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text('ThemeMode Example'),
      ),
      body: Column(
        children: [
          RadioListTile<ThemeMode>(
            title: Text('Light Mode'),
            value: ThemeMode.light,
            groupValue: theme.themmode,
            onChanged: theme.themechange,
          ),
          RadioListTile<ThemeMode>(
            title: Text('Dark Mode'),
            value: ThemeMode.dark,
            groupValue: theme.themmode,
            onChanged: theme.themechange,
          ),
          // Switch(
          //   value: theme.themmode,
          //   onChanged: (value) {
          //     theme.themechange(value);
          //   },
          // ),
        ],
      ),
    );
  }
}
