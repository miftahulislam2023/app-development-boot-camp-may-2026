import 'package:flutter/material.dart';

class NoExpense extends StatelessWidget {
    const NoExpense({super.key});

    @override
    Widget build(BuildContext context) {
        return Center(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                    Image.asset(
                        'assets/images/logo/no_expense_logo.png',
                        width: 120,
                        height: 120,
                    ),
                    
                    const SizedBox(height: 20),
                    
                    const Text(
                        "No expenses yet!",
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
        );
    }
}
