import 'package:flutter/material.dart';

import 'screens/tela_login.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vence Quando?',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blueAccent,
        inputDecorationTheme: InputDecorationTheme(
          border: const OutlineInputBorder(),
        ),
      ),
      home: const TelaLogin(),
    );
  }
}
