import 'package:flutter_riverpod/legacy.dart';
import 'package:mexpense/features/transactions/domain/entities/transaction.dart';
import 'package:mexpense/features/transactions/domain/usecases/add_transaction.dart';
import 'package:mexpense/features/transactions/domain/usecases/delete_transaction.dart';
import 'package:mexpense/features/transactions/domain/usecases/get_transactions.dart';
import 'package:mexpense/features/transactions/presentation/providers/transaction_state.dart';

class TransactionNotifier extends StateNotifier<TransactionState> {
  final AddTransaction addTransactionUseCase;
  final GetTransactions getTransactionsUseCase;
  final DeleteTransaction deleteTransactionUseCase;

  TransactionNotifier({
    required this.addTransactionUseCase,
    required this.getTransactionsUseCase,
    required this.deleteTransactionUseCase,
  }) : super(TransactionState.initial());

  // load all transactions
  Future<void> loadTransactions() async {
    state = state.copyWith(isLoading: true);

    final data = await getTransactionsUseCase();

    state = state.copyWith(
      transactions: data,
      isLoading: false,
    );
  }

  // delete all transactions (7d, 30d, all)
  Future<void> deleteAllFiltered() async {
    final now = DateTime.now();

    Iterable<Transaction> recentTransactions;
    if (state.filter == '7d') {
      recentTransactions = state.transactions.where((tx) => tx.date.isAfter(now.subtract(const Duration(days: 7))));
    } else if (state.filter == '30d') {
      recentTransactions = state.transactions.where((tx) => tx.date.isAfter(now.subtract(const Duration(days: 30))));
    } else {
      recentTransactions = state.transactions;
    }

    for (final tx in recentTransactions.toList()) {
      await deleteTransactionUseCase(tx.id);
    }

    await loadTransactions();
  }

  // add
  Future<void> add(Transaction tx) async {
    await addTransactionUseCase(tx);
    await loadTransactions();
  }

  // delete
  Future<void> delete(String id) async {
    await deleteTransactionUseCase(id);
    await loadTransactions();
  }

  // set filter
  void setFilter(String filter) {
    state = state.copyWith(filter: filter);
  }

  List<Transaction> get filteredTransactions {
    final now = DateTime.now();

    if (state.filter == '7d') {
      return state.transactions.where((tx) {
        return tx.date.isAfter(now.subtract(const Duration(days: 7)));
      }).toList();
    }

    if (state.filter == '30d') {
      return state.transactions.where((tx) {
        return tx.date.isAfter(now.subtract(const Duration(days: 30)));
      }).toList();
    }

    return state.transactions;
  }

  List<Map<String, dynamic>> get filteredByCategory {
    final now = DateTime.now();

    Iterable<Transaction> recentTransactions;
    if (state.filter == '7d') {
      recentTransactions = state.transactions.where((tx) => tx.date.isAfter(now.subtract(const Duration(days: 7))));
    } else if (state.filter == '30d') {
      recentTransactions = state.transactions.where((tx) => tx.date.isAfter(now.subtract(const Duration(days: 30))));
    } else {
      recentTransactions = state.transactions;
    }

    final Map<String, double> categorySums = {};
    for (final tx in recentTransactions) {
      if (tx.type == 'expense') {
        categorySums[tx.category] = (categorySums[tx.category] ?? 0.0) + tx.amount;
      }
    }
    return categorySums.entries
        .map((entry) => {'category': entry.key, 'amount': entry.value})
        .toList();
  }

  double get totalIncome {
    return filteredTransactions
        .where((tx) => tx.type == 'income')
        .fold(0.0, (sum, tx) => sum + tx.amount);
  }

  double get totalExpense {
    return filteredTransactions
        .where((tx) => tx.type == 'expense')
        .fold(0.0, (sum, tx) => sum + tx.amount);
  }

  double get balance {
    double income = 0;
    double expense = 0;
    for (final tx in state.transactions) {
      if (tx.type == 'income'){
        income += tx.amount;
      }
      else {
        expense += tx.amount;
      }
    }
    return income - expense;
  }

}