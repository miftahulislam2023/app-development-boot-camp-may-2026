import 'package:mexpense/features/expense/domain/expense.dart';

abstract class ExpenseEvent {}

class LoadExpensesEvent extends ExpenseEvent {}

class AddExpenseEvent extends ExpenseEvent {
  final Expense expense;
  AddExpenseEvent(this.expense);
}

class FilterExpenseEvent extends ExpenseEvent{
  final String category;

  FilterExpenseEvent(this.category);
}

class AddTotalIncomeEvent extends ExpenseEvent{
  final double totalIncome;
  AddTotalIncomeEvent(this.totalIncome);
}

class SetBudgetEvent extends ExpenseEvent {
  final String category;
  final double amount;
  SetBudgetEvent(this.category, this.amount);
}