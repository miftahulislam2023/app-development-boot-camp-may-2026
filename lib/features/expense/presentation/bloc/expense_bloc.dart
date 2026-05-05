import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mexpense/features/expense/domain/expense.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_event.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  final List<Expense> _allExpenses = [];
  String selectedCategory = "All";
  ExpenseBloc() : super(ExpenseInitial()) {
    on<AddExpenseEvent>((event, emit) {
      _allExpenses.add(event.expense);
      //print(event.expense);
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
      allExpenses: List.from(_allExpenses),
      filteredExpenses: filtered,
    );
  }
}
