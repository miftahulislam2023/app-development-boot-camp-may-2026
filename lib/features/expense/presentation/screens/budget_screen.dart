import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_bloc.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_state.dart';

class BudgetScreen extends StatelessWidget {
  const BudgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: BlocBuilder<ExpenseBloc, ExpenseState>(


          builder: (context, state) {
            if (state is ExpenseLoaded) {
             
             final expenses = state.allExpenses;
            double food = 0;
            double transport = 0;
            double shopping = 0;

            for(var e in expenses){
               if (e.category == "Food") food += e.amount;
                if (e.category == "Transport") transport += e.amount;
                if (e.category == "Shopping") shopping += e.amount;
            }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Budget",
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 20),
                  _buildBudgetItem("Food", food, state.budgets["Food"] ?? 500),
                  _buildBudgetItem("Transport", transport, state.budgets["Transport"] ?? 300),
                  _buildBudgetItem("Shopping", shopping, state.budgets["Shopping"] ?? 400),
                ],
              );
            }

            return const Center(child: Text("No Data"));
          },
        ),
      ),
    );
  }
}

Widget _buildBudgetItem(String title, double spent, double total) {
  final double progress = (spent / total).clamp(0, 1);

  return Card(
    margin: const EdgeInsets.only(bottom: 16),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text(title), Text("${spent.toStringAsFixed(0)}/$total")],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(value: progress),
        ],
      ),
    ),
  );
}
