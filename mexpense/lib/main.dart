import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mexpense/pages/landing_page.dart';

void main() async {
    WidgetsFlutterBinding.ensureInitialized();

    await Hive.initFlutter(); // Initialize Hive
    await Hive.openBox('myBox'); // Open a Hive box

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
