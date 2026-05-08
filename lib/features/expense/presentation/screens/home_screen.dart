import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_bloc.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_state.dart';
import 'package:mexpense/features/expense/presentation/screens/add_expense_screen.dart';
import 'package:mexpense/features/expense/presentation/screens/add_total_income.dart';
import 'package:mexpense/features/expense/presentation/widgets/transaction_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddExpenseScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Greetings
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Hello Miftah.",
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),

                  ElevatedButton(
                    onPressed: () {
                      //showModalBottomSheet code
                      showModalBottomSheet(
                        context: context,
                        builder: (BuildContext context) {
                          return const AddTotalIncome();
                        },
                      );

                      //show bottom modal sheet code ends
                    },
                    child: const Text("Add total income"),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              //Balance Card
              BlocBuilder<ExpenseBloc, ExpenseState>(
                builder: (context, state) {
                  double totalBalance = context.watch<ExpenseBloc>().totalIncome; // starting balance

                  if (state is ExpenseLoaded) {
                    for (var e in state.allExpenses) {
                      totalBalance -= e.amount;
                    }
                  }

                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2563EB), Color(0xFF1D4ED8)],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Total Balance",
                          style: TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "\$${totalBalance.toStringAsFixed(2)}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              Text(
                "Recent Transactions",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              Expanded(
                child: BlocBuilder<ExpenseBloc, ExpenseState>(
                  builder: (context, state) {
                    if (state is ExpenseLoaded) {
                      if (state.allExpenses.isEmpty) {
                        return const Center(child: Text("No Expenses Yet"));
                      }
                      return ListView.builder(
                        itemCount: state.allExpenses.length,
                        itemBuilder: (context, index) {
                          final item = state.allExpenses[index];
                          //print(item);
                          return TransactionItem(
                            title: item.title,
                            category: item.category,
                            amount: "-\$${item.amount.toStringAsFixed(2)}",
                          );
                        },
                      );
                    } else {
                      return const Center(child: Text("No expenses yet"));
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
