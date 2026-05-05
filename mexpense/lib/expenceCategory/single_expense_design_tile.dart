import 'package:flutter/material.dart';

class SingleExpenseTile extends StatelessWidget {
    final String category;
    final String title;
    final String amount;
    final String date;
    final Color color;
    final IconData icon;

    const SingleExpenseTile({
        super.key,
        required this.category,
        required this.title,
        required this.amount,
        required this.date,
        required this.color,
        required this.icon,
    });

    @override
    Widget build(BuildContext context) {
        return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
            ),
            
            child: Row(
                children: [
                    // Icon Box
                    Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(10),
                        ),
                        
                        child: Icon(icon, color: color),
                    ),

                    const SizedBox(width: 12),

                    // Title + Date
                    Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                                Text(
                                    title,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                    ),
                                ),
                                
                                const SizedBox(height: 4),
                                
                                Text(
                                    date,
                                    style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12,
                                    ),
                                ),
                            ],
                        ),
                    ),

                    // Amount
                    Text(
                        amount,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.red, // same as your theme
                        ),
                    ),
                ],
            ),
        );
    }
}
