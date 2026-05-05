import 'package:flutter/material.dart';
import 'package:mexpense/expenceCategory/single_expense_design_tile.dart';

class HasExpense extends StatelessWidget {
    const HasExpense({super.key});

    @override
    Widget build(BuildContext context) {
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
                    child: ListView(
                        children: [
                            SingleExpenseTile(
                                category: "Food",
                                title: "Food & Drinks",
                                amount: "\$18.50",
                                date: "May 6, 2025",
                                color: Colors.red,
                                icon: Icons.restaurant,
                            ),
                            SingleExpenseTile(
                                category: "Transport",
                                title: "Transport",
                                amount: "\$12.00",
                                date: "May 5, 2025",
                                color: Colors.brown,
                                icon: Icons.directions_bus,
                            ),
                            SingleExpenseTile(
                                category: "Food",
                                title: "Food & Drinks",
                                amount: "\$18.50",
                                date: "May 6, 2025",
                                color: Colors.red,
                                icon: Icons.restaurant,
                            ),
                            SingleExpenseTile(
                                category: "Transport",
                                title: "Transport",
                                amount: "\$12.00",
                                date: "May 5, 2025",
                                color: Colors.brown,
                                icon: Icons.directions_bus,
                            ),
                            SingleExpenseTile(
                                category: "Food",
                                title: "Food & Drinks",
                                amount: "\$18.50",
                                date: "May 6, 2025",
                                color: Colors.red,
                                icon: Icons.restaurant,
                            ),
                            SingleExpenseTile(
                                category: "Transport",
                                title: "Transport",
                                amount: "\$12.00",
                                date: "May 5, 2025",
                                color: Colors.brown,
                                icon: Icons.directions_bus,
                            ),
                            SingleExpenseTile(
                                category: "Food",
                                title: "Food & Drinks",
                                amount: "\$18.50",
                                date: "May 6, 2025",
                                color: Colors.red,
                                icon: Icons.restaurant,
                            ),
                            SingleExpenseTile(
                                category: "Transport",
                                title: "Transport",
                                amount: "\$12.00",
                                date: "May 5, 2025",
                                color: Colors.brown,
                                icon: Icons.directions_bus,
                            ),
                            SingleExpenseTile(
                                category: "Food",
                                title: "Food & Drinks",
                                amount: "\$18.50",
                                date: "May 6, 2025",
                                color: Colors.red,
                                icon: Icons.restaurant,
                            ),
                            SingleExpenseTile(
                                category: "Transport",
                                title: "Transport",
                                amount: "\$12.00",
                                date: "May 5, 2025",
                                color: Colors.brown,
                                icon: Icons.directions_bus,
                            ),
                        ],
                    ),
                ),
            ],
        );
    }
}
