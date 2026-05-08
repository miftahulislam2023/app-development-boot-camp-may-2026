import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mexpense/expenseList/expense_db.dart';
import 'package:mexpense/expenceCategory/single_expense_design_tile.dart';

class HasExpense extends StatelessWidget {
    const HasExpense({super.key});

    @override
    Widget build(BuildContext context) {
        return ValueListenableBuilder(
            valueListenable: ExpenseDB.myBox.listenable(),

            builder: (context, box, child) {
                final expenses = ExpenseDB.getExpenses();
                return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        const Padding(
                            padding: EdgeInsets.only(top: 15.0, left: 16),
                            child: Text(
                                "Recent Expenses",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                ),
                            ),
                        ),

                        const SizedBox(height: 10),

                        Expanded(
                            child: ListView.builder(
                            itemCount: expenses.length,
                                itemBuilder: (context, index) {
                                    final expense = expenses[index];
                                    return Dismissible(
                                        key: Key(index.toString()),
                                        direction: DismissDirection.endToStart,
                                        background: Container(
                                            alignment: Alignment.centerRight,
                                            padding: const EdgeInsets.only(right: 20),
                                            margin: const EdgeInsets.only(bottom: 12),
                                            
                                            decoration: BoxDecoration(
                                                color: Colors.red,
                                                borderRadius: BorderRadius.circular(15),
                                            ),
                                            
                                            child: const Icon(
                                                Icons.delete,
                                                color: Colors.white,
                                            ),
                                        ),

                                        confirmDismiss: (direction) async {
                                            return await showDialog(
                                                context: context,
                                                builder: (context) {
                                                    return AlertDialog(
                                                        backgroundColor: Colors.white,
                                                        title: const Text("Delete Expense"),
                                                        content: const Text("Are you sure you want to delete this expense?"),

                                                        actions: [
                                                            TextButton(
                                                                onPressed: () {
                                                                    Navigator.pop(context, false);
                                                                },
                                                                child: const Text("Cancel"),
                                                            ),

                                                            TextButton(
                                                                onPressed: () {
                                                                    Navigator.pop(context, true);
                                                                },
                                                                child: const Text("Delete", style: TextStyle(color: Colors.red)),
                                                            ),
                                                        ],
                                                    );
                                                },
                                            );
                                        },

                                        onDismissed: (direction) {
                                            ExpenseDB.deleteExpense(index);
                                            ScaffoldMessenger.of(context).showSnackBar(
                                                const SnackBar(
                                                    content: Text("Expense deleted"),
                                                ),
                                            );
                                        },

                                        child: SingleExpenseTile(
                                            category: expense['category'],
                                            title: expense['title'],
                                            amount: "\$${expense['amount']}",
                                            date: expense['date'],

                                            color: getCategoryColor(expense['category']),
                                            icon: getCategoryIcon(expense['category']),
                                        ),
                                    );
                                },
                            ),
                        ),
                    ],
                );
            },
        );
    }

    Color getCategoryColor(String category) {
        switch(category) {
            case "Food":
                return Colors.red;
            case "Transport":
                return Colors.brown;
            case "Shopping":
                return Colors.orange;
            case "Utilities":
                return Colors.blue;
            default:
                return Colors.purple;
        }
    }

    IconData getCategoryIcon(String category) {
        switch(category) {
            case "Food":
                return Icons.restaurant;
            case "Transport":
                return Icons.directions_bus;
            case "Shopping":
                return Icons.shopping_bag;
            case "Utilities":
                return Icons.lightbulb;
            default:
                return Icons.category;
        }
    }
}
