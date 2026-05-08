import 'package:hive/hive.dart';

class ExpenseDB {
    static final myBox = Hive.box('myBox');

    // Get all expenses
    static List getExpenses() {
        return myBox.values.toList();
    }

    // Add expense
    static void addExpense({
        required String category,
        required String title,
        required double amount,
        required String date,
        required String notes,
    }) {
        myBox.add({
            "category": category,
            "title": title,
            "amount": amount,
            "date": date,
            "notes": notes,
        });
    }
}
