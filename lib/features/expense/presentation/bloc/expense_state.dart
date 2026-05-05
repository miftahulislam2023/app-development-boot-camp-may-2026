import 'package:mexpense/features/expense/domain/expense.dart';

abstract class ExpenseState {}

//New State will be added only if the UI shape is changed

class ExpenseInitial extends ExpenseState{}


class ExpenseLoaded extends ExpenseState {
  final List<Expense> allExpenses;
  final List<Expense> filteredExpenses;

  ExpenseLoaded({
    required this.allExpenses,
    required this.filteredExpenses,
  });
}

