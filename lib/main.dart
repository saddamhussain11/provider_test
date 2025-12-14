import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_test/provider/auth_provider.dart';
import 'package:provider_test/provider/count_provider.dart';
import 'package:provider_test/provider/favorite_provider.dart';
import 'package:provider_test/provider/opacity_provider.dart';
import 'package:provider_test/provider/theme_provider.dart';
import 'package:provider_test/screen/count_example.dart';
import 'package:provider_test/screen/favorite_example.dart';
import 'package:provider_test/screen/login_screen.dart';
import 'package:provider_test/screen/opacity_example.dart';
import 'package:provider_test/screen/theme_mode_screen.dart';
import 'package:provider_test/screen/valuenotifier_screen.dart';
import 'package:provider_test/stateless&statefull_examples/statefull_example.dart';
import 'package:provider_test/stateless&statefull_examples/stateles_example.dart';
import 'package:provider_test/stateless&statefull_examples/why_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CountProvider()),
        ChangeNotifierProvider(create: (_) => OpacityProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: Builder(
        builder: (BuildContext context) {
          final theme = Provider.of<ThemeProvider>(context);
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Flutter Demo',
            themeMode: theme.themmode, // ThemeMode.light / dark / system

            theme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.red,
                brightness: Brightness.light,
              ),
            ),

            darkTheme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.blue,
                brightness: Brightness.dark,
              ),
            ),
            home: LoginScreen(),
          );
        },
      ),
    );
  }
}
