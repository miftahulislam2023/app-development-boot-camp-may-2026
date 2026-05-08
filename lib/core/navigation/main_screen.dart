import 'package:flutter/material.dart';
import 'package:mexpense/features/expense/presentation/screens/activity_screen.dart';
import 'package:mexpense/features/expense/presentation/screens/budget_screen.dart';
import 'package:mexpense/features/expense/presentation/screens/home_screen.dart';
import 'package:mexpense/features/expense/presentation/screens/settings_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  List<Widget> screens = [
    const HomeScreen(),
    const ActivityScreen(),
    const BudgetScreen(),
    const SettingsScreen(),
  ];
  void onTapItem(int value) {
    setState(() {
      selectedIndex = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) => onTapItem(value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: "Home"),
          NavigationDestination(icon: Icon(Icons.list_alt), label: "Activity"),
          NavigationDestination(
            icon: Icon(Icons.pie_chart_outline),
            label: "Budget",
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}
