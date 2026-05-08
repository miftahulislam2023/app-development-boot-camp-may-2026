import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_bloc.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_event.dart';

class AddTotalIncome extends StatefulWidget {
  const AddTotalIncome({super.key});

  @override
  State<AddTotalIncome> createState() => _AddTotalIncomeState();
}

class _AddTotalIncomeState extends State<AddTotalIncome> {
  final amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            keyboardType: TextInputType.number,
            controller: amountController,
            decoration: const InputDecoration(hintText: "Add total Income"),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              final amount = double.tryParse(amountController.text) ?? 0;
              if (amount < 0 || amount == 0) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text("Please add a valid total")));
                return;
              }
              context.read<ExpenseBloc>().add(AddTotalIncomeEvent(amount));
              amountController.clear();
              Navigator.pop(context);
            },
            child: const Text("Add income"),
          ),
        ],
      ),
    );
  }
}
