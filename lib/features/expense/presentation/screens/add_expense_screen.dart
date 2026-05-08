import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mexpense/features/expense/domain/expense.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_bloc.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_event.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_state.dart';
import 'package:mexpense/features/expense/presentation/widgets/primary_button.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final titleController = TextEditingController();
  final amountController = TextEditingController();
  String selectedCategory = "Food";

  final categories = ["Food", "Transport", "Shopping"];

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Expense")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: amountController,
              decoration: const InputDecoration(labelText: "Amount"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),

            DropdownButtonFormField(
              initialValue: selectedCategory,
              items: categories.map((e) {
                return DropdownMenuItem(value: e, child: Text(e));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
              decoration: const InputDecoration(labelText: "Select Category"),
            ),
            const Spacer(),
            PrimaryButton(
              text: "Add expense",
              onPressed: () {
                //print(titleController.text);
                //print(amountController.text);

                if (titleController.text.isEmpty ||
                    amountController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please fill all the fields."),
                    ),
                  );
                  return;
                }

                final expenseAmount = double.tryParse(amountController.text) ?? 0;
                final currentExpenses = context.read<ExpenseBloc>().state;
                double totalSpent = 0;
                double totalIncome = 0;
                if (currentExpenses is ExpenseLoaded) {
                  for (var e in currentExpenses.allExpenses) {
                    totalSpent += e.amount;
                  }
                  totalIncome = currentExpenses.totalIncome;
                }
                final remainingBalance = totalIncome - totalSpent;

                if (expenseAmount > remainingBalance) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Expense amount exceeds remaining balance: \$${remainingBalance.toStringAsFixed(2)}"),
                    ),
                  );
                  return;
                }

                context.read<ExpenseBloc>().add(
                  AddExpenseEvent(
                    Expense(
                      title: titleController.text,
                      amount: expenseAmount,
                      category: selectedCategory,
                    ),
                  ),
                );

                titleController.clear();
                amountController.clear();
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
