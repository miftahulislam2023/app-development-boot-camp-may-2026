import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:mexpense/features/expense/domain/expense.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_event.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  final List<Expense> _allExpenses = [];
  String selectedCategory = "All";
  late final Box box;
  double totalIncome = 0;
  Map<String, double> budgets = {
    "Food": 500,
    "Transport": 300,
    "Shopping": 400,
  };

  ExpenseBloc()
    : super(
        ExpenseLoaded(allExpenses: [], filteredExpenses: [], totalIncome: 0.0, budgets: {
          "Food": 500,
          "Transport": 300,
          "Shopping": 400,
        }),
      ) {
    box = Hive.box("expenseBox");

    on<AddTotalIncomeEvent>((event, emit) {
      totalIncome = event.totalIncome;
      box.put("totalIncome", totalIncome);
      emit(_getFilteredState(totalIncome));
    });

    on<LoadExpensesEvent>((event, emit) {
      _allExpenses.clear();
      final List storedExpenses = box.get('expenses', defaultValue: []);
      for (var item in storedExpenses) {
        if (item is Map) {
          _allExpenses.add(Expense.fromMap(item));
        } else if (item is Expense) {
          _allExpenses.add(item);
        }
      }

      totalIncome = box.get('totalIncome', defaultValue: 0.0);
      budgets = Map<String, double>.from(box.get('budgets', defaultValue: {
        "Food": 500.0,
        "Transport": 300.0,
        "Shopping": 400.0,
      }));

      emit(_getFilteredState(totalIncome));
    });

    on<AddExpenseEvent>((event, emit) {
      _allExpenses.add(event.expense);
      final storedExpenses = _allExpenses.map((expense) => expense.toMap()).toList();
      box.put("expenses", storedExpenses);

      emit(_getFilteredState(totalIncome));
    });

    on<FilterExpenseEvent>((event, emit) {
      selectedCategory = event.category;
      emit(_getFilteredState(totalIncome));
    });

    on<SetBudgetEvent>((event, emit) {
      budgets[event.category] = event.amount;
      box.put("budgets", budgets);
      emit(_getFilteredState(totalIncome));
    });
  }

  ExpenseState _getFilteredState(double total) {
    List<Expense> filtered;

    if (selectedCategory == "All") {
      filtered = List.from(_allExpenses);
    } else {
      filtered = _allExpenses
          .where((e) => e.category == selectedCategory)
          .toList();
    }

    return ExpenseLoaded(
      totalIncome: total,
      allExpenses: List<Expense>.from(_allExpenses).reversed.toList(),
      filteredExpenses: filtered.reversed.toList(),
      budgets: Map.from(budgets),
    );
  }
}
