import 'package:flutter/material.dart';
import 'package:mexpense/pages/landing_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
    const MyApp({super.key});

    @override
    Widget build(BuildContext context) {
        return MaterialApp(
            title: 'MExpense',
            debugShowCheckedModeBanner: false,
            home: const LandingPage(),
        );
    }
}
