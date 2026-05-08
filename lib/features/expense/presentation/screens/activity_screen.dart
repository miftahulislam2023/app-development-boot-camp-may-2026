import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_bloc.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_event.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_state.dart';
import 'package:mexpense/features/expense/presentation/widgets/transaction_item.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = ["All", "Food", "Transport", "Shopping"];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            //Title
            Text("Activity", style: Theme.of(context).textTheme.headlineLarge),

            const SizedBox(height: 16),

            //Filter Chips
            BlocBuilder<ExpenseBloc, ExpenseState>(
              builder: (context, state) {
                return SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      return ChoiceChip(
                        label: Text(categories[index]),
                        selected: context.read<ExpenseBloc>().selectedCategory ==
                            categories[index],
                        onSelected: (value) {
                          context.read<ExpenseBloc>().add(
                            FilterExpenseEvent(categories[index]),
                          );
                        },
                      );
                    },
                  ),
                );
              },
            ),
            //Transaction lists.
            const SizedBox(height: 20),
            Expanded(
              child: BlocBuilder<ExpenseBloc,ExpenseState>(
                builder: (context, state) {
                  if (state is ExpenseLoaded) {
                    if (state.filteredExpenses.isEmpty) {
                      return const Center(child: Text("No Data"));
                    }

                    return ListView.builder(
                      itemCount: state.filteredExpenses.length,
                      itemBuilder: (context, index) {
                        final item = state.filteredExpenses[index];
                        return TransactionItem(
                          title: item.title,
                          category: item.category,
                          amount: "-\$${item.amount}",
                        );
                      },
                    );
                  }
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
