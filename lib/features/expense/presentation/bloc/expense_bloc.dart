import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:mexpense/features/expense/domain/expense.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_event.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  final List<Expense> _allExpenses = [];
  String selectedCategory = "All";
  final box = Hive.box("expenseBox");

  ExpenseBloc() : super(ExpenseLoaded(allExpenses: [], filteredExpenses: [])) {
    on<LoadExpensesEvent>((event, emit) {
      _allExpenses.clear();

      for (var item in box.values) {
        _allExpenses.add(
          Expense(
            title: item['title'],
            category: item['category'],
            amount: item['amount'],
          ),
        );
      }

      emit(_getFilteredState());
    });

    on<AddExpenseEvent>((event, emit) {
      _allExpenses.add(event.expense);
      //print(event.expense);

      box.add({
        'title': event.expense.title,
        'category': event.expense.category,
        'amount': event.expense.amount,
      });

      emit(_getFilteredState());
    });

    on<FilterExpenseEvent>((event, emit) {
      selectedCategory = event.category;
      emit(_getFilteredState());
    });
  }

  ExpenseState _getFilteredState() {
    List<Expense> filtered;

    if (selectedCategory == "All") {
      filtered = List.from(_allExpenses);
    } else {
      filtered = _allExpenses
          .where((e) => e.category.toLowerCase() == selectedCategory)
          .toList();
    }

    return ExpenseLoaded(
      allExpenses: List<Expense>.from(_allExpenses).reversed.toList(),
      filteredExpenses: filtered.reversed.toList(),
    );
  }
}
