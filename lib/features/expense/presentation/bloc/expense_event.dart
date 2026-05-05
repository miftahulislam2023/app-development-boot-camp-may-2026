import 'package:mexpense/features/expense/domain/expense.dart';

abstract class ExpenseEvent {}

class AddExpenseEvent extends ExpenseEvent {
  final Expense expense;
  AddExpenseEvent(this.expense);
}

class FilterExpenseEvent extends ExpenseEvent{
  final String category;

  FilterExpenseEvent(this.category);
}
