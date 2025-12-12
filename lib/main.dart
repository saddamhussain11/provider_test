import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_test/provider/count_provider.dart';
import 'package:provider_test/provider/opacity_provider.dart';
import 'package:provider_test/screen/count_example.dart';
import 'package:provider_test/screen/opacity_example.dart';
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
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          // This is the theme of your application.
          colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const OpacityExample(),
      ),
    );
  }
}
