import 'package:flutter/material.dart';

class ExpenseDB {
    static List<Map<String, dynamic>> expenses = [
        {
            "category": "Food",
            "title": "Food & Drinks",
            "amount": 18.50,
            "date": "May 6, 2025",
            "color": Colors.red,
            "icon": Icons.restaurant,
        },

        {
            "category": "Transport",
            "title": "Transport",
            "amount": 12.00,
            "date": "May 5, 2025",
            "color": Colors.brown,
            "icon": Icons.directions_bus,
        },
    ];
}
