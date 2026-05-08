import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mexpense/core/theme/theme_bloc/theme_bloc.dart';
import 'package:mexpense/core/theme/theme_bloc/theme_event.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_bloc.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_event.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_state.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final foodController = TextEditingController();
  final transportController = TextEditingController();
  final shoppingController = TextEditingController();

  @override
  void dispose() {
    foodController.dispose();
    transportController.dispose();
    shoppingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ExpenseBloc>().state;
    if (state is ExpenseLoaded && foodController.text.isEmpty) {
      foodController.text = state.budgets["Food"]?.toString() ?? "500";
      transportController.text = state.budgets["Transport"]?.toString() ?? "300";
      shoppingController.text = state.budgets["Shopping"]?.toString() ?? "400";
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Settings", style: Theme.of(context).textTheme.headlineLarge),

            const SizedBox(height: 20),
            SwitchListTile(
              title: const Text("Dark mode"),
              value: context.watch<ThemeBloc>().state.isDark,
              onChanged: (value) {
                context.read<ThemeBloc>().add(ToggleThemeEvent());
              },
            ),

            const SizedBox(height: 20),
            Text("Set Budgets", style: Theme.of(context).textTheme.titleLarge),

            const SizedBox(height: 10),
            TextField(
              controller: foodController,
              decoration: const InputDecoration(labelText: "Food Budget"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: transportController,
              decoration: const InputDecoration(labelText: "Transport Budget"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: shoppingController,
              decoration: const InputDecoration(labelText: "Shopping Budget"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final food = double.tryParse(foodController.text) ?? 500;
                final transport = double.tryParse(transportController.text) ?? 300;
                final shopping = double.tryParse(shoppingController.text) ?? 400;

                context.read<ExpenseBloc>().add(SetBudgetEvent("Food", food));
                context.read<ExpenseBloc>().add(SetBudgetEvent("Transport", transport));
                context.read<ExpenseBloc>().add(SetBudgetEvent("Shopping", shopping));

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Budgets updated")),
                );
              },
              child: const Text("Save Budgets"),
            ),
          ],
        ),
      ),
    );
  }
}
