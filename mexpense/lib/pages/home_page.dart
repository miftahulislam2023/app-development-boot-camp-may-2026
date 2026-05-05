import 'package:flutter/material.dart';
import 'package:mexpense/expenceCategory/category_item_tile.dart';

class HomePage extends StatelessWidget {
    const HomePage({super.key});

    @override
    Widget build(BuildContext context) {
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
                                        children: const [
                                            Text(
                                                "Total Expense",
                                                style: TextStyle(color: Colors.white70),
                                            ),
                                        
                                            SizedBox(height: 8),
                                        
                                            Text(
                                                "\$0.00",
                                                style: TextStyle(
                                                    fontSize: 26,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white,
                                                ),
                                            ),
                                        
                                            SizedBox(height: 6),
                                        
                                            Text(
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

                        // Empty State (No Expenses Yet)
                        Expanded(
                            child: Center(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                        Image.asset('assets/images/logo/no_expense_logo.png', width: 120, height: 120),

                                        const SizedBox(height: 20),
                                        
                                        const Text(
                                            "No Expenses Yet!",
                                            style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                            ),
                                        ),
                                        
                                        const SizedBox(height: 8),
                                        
                                        const Text(
                                            "Tap the + button to add\nyour first expense.",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(color: Colors.grey),
                                        ),
                                    ],
                                ),
                            ),
                        ),
                    ],
                ),
            ),

            // Floating Add Button
            floatingActionButton: FloatingActionButton(
                backgroundColor: const Color(0xFF6A5AE0),
                onPressed: () {},
                shape: const CircleBorder(),
                child: const Icon(Icons.add, color: Colors.white),
            ),
        );
    }
}
