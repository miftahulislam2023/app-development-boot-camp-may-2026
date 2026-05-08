import 'package:hive/hive.dart';

class ExpenseDB {
    static final myBox = Hive.box('myBox');

    static List getExpenses() {
        return myBox.values.toList();
    }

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

    static void deleteExpense(int index) {
        myBox.deleteAt(index);
    }

    static double calculateTotalExpense() {
        double total = 0;

        final expenses = getExpenses();

        for (var expense in expenses) {
            total += expense['amount'];
        }

        return total;
    }
}
