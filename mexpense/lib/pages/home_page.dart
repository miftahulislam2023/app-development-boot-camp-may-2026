import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mexpense/expenseList/expense_db.dart';
import 'package:mexpense/expenceCategory/has_expense.dart';
import 'package:mexpense/addExpense/add_expense_sheet.dart';
import 'package:mexpense/expenceCategory/no_expense_design.dart';
import 'package:mexpense/expenceCategory/category_item_tile.dart';

class HomePage extends StatelessWidget {
    const HomePage({super.key});

    @override
    Widget build(BuildContext context) {
        // final expenses = ExpenseDB.getExpenses();

        return Scaffold(
            backgroundColor: Colors.white,
            
            appBar: AppBar(
                elevation: 0,
                backgroundColor: Colors.transparent,
                foregroundColor: Colors.black,
                
                title: const Text(
                    "MExpense",
                    style: TextStyle(fontWeight: FontWeight.bold),
                ),
                centerTitle: true,
                
                actions: const [
                    Padding(
                        padding: EdgeInsets.only(right: 16),
                        child: Icon(Icons.notifications_none),
                    ),
                ],
                
                leading: const Padding(
                    padding: EdgeInsets.only(left: 16),
                    child: Icon(Icons.menu),
                ),
            ),
        
            body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        const SizedBox(height: 10),

                        // Total Expense Card
                        Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                    colors: [
                                        Color(0xFF6A5AE0),
                                        Color(0xFF8E7CFF),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                ),
                            
                                borderRadius: BorderRadius.circular(20),
                            ),
                        
                            child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                    Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                            const Text(
                                                "Total Expense",
                                                style: TextStyle(color: Colors.white70),
                                            ),
                                        
                                            const SizedBox(height: 8),

                                            // Total Expense Banner
                                            ValueListenableBuilder(
                                                valueListenable: ExpenseDB.myBox.listenable(),

                                                builder: (context, box, child) {
                                                    final totalExpense = ExpenseDB.calculateTotalExpense();
                                                    return Text(
                                                        "\$${totalExpense.toStringAsFixed(2)}",

                                                        style: const TextStyle(
                                                            fontSize: 26,
                                                            fontWeight: FontWeight.bold,
                                                            color: Colors.white,
                                                        ),
                                                    );
                                                },
                                            ),
                                        
                                            const SizedBox(height: 6),
                                        
                                            const Text(
                                                "May 2025",
                                                style: TextStyle(color: Colors.white70),
                                            ),
                                        ],
                                    ),
                                
                                    Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                            color: Colors.white.withValues(alpha: 0.2),
                                            borderRadius: BorderRadius.circular(12),
                                        ),
                                    
                                        child: const Icon(Icons.bar_chart, color: Colors.white),
                                    ),
                                ],
                            ),
                        ),

                        const SizedBox(height: 20),

                        // Categories Label
                        const Text(
                            "Categories",
                            style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        
                        const SizedBox(height: 10),

                        // Categories List (All, Food, Transport, Shopping, Others)
                        SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                    CategoryItem(title: "All", icon: Icons.grid_view, color: const Color(0xFF6A5AE0)),
                                    CategoryItem(title: "Food", icon: Icons.restaurant, color: Colors.red),
                                    CategoryItem(title: "Transport", icon: Icons.directions_bus, color: Colors.brown),
                                    CategoryItem(title: "Shopping", icon: Icons.shopping_bag, color: const Color(0xFFFFD93D)),
                                    CategoryItem(title: "Others", icon: Icons.more_horiz, color: const Color(0xFF6A5AE0)),
                                ],
                            ),
                        ),

                        // Has Expense or Not
                        Expanded(
                            child: ValueListenableBuilder(
                                valueListenable: ExpenseDB.myBox.listenable(),
                                builder: (context, box, child) {
                                    final expenses = ExpenseDB.getExpenses();
                                    return expenses.isEmpty ? NoExpense() : const HasExpense();
                                },
                            ),
                        ),
                    ],
                ),
            ),

            // Floating Add Button
            floatingActionButton: FloatingActionButton(
                backgroundColor: const Color(0xFF6A5AE0),
                onPressed: () {
                    _showAddExpenseSheet(context);
                },
                shape: const CircleBorder(),
                child: const Icon(Icons.add, color: Colors.white),
            ),
        );
    }

    // Add Expense Sheet after clicking "+" Icon
    void _showAddExpenseSheet(BuildContext context) {
        showModalBottomSheet(
            context: context,
            isScrollControlled: true, // Allows the sheet to be full height
            backgroundColor: Colors.transparent,
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                ),
            ),
            builder: (context) => AddExpenseSheet(),
        );
    }
}
