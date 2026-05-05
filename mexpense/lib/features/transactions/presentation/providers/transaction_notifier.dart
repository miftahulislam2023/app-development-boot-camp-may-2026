import 'package:flutter_riverpod/legacy.dart';
import 'package:mexpense/features/transactions/domain/entities/transaction.dart';
import 'package:mexpense/features/transactions/domain/usecases/add_transaction.dart';
import 'package:mexpense/features/transactions/domain/usecases/delete_transaction.dart';
import 'package:mexpense/features/transactions/domain/usecases/get_transactions.dart';
import 'package:mexpense/features/transactions/domain/usecases/update_transaction.dart';
import 'package:mexpense/features/transactions/presentation/providers/transaction_state.dart';

class TransactionNotifier extends StateNotifier<TransactionState> {
  final AddTransaction addTransactionUseCase;
  final GetTransactions getTransactionsUseCase;
  final UpdateTransaction updateTransactionUseCase;
  final DeleteTransaction deleteTransactionUseCase;

  TransactionNotifier({
    required this.addTransactionUseCase,
    required this.getTransactionsUseCase,
    required this.updateTransactionUseCase,
    required this.deleteTransactionUseCase,
  }) : super(TransactionState.initial());

  /// Load all transactions
  Future<void> loadTransactions() async {
    state = state.copyWith(isLoading: true);

    final data = await getTransactionsUseCase();

    state = state.copyWith(
      transactions: data,
      isLoading: false,
    );
  }

  /// Add
  Future<void> add(Transaction tx) async {
    await addTransactionUseCase(tx);
    await loadTransactions();
  }

  /// Update
  Future<void> update(Transaction tx) async {
    await updateTransactionUseCase(tx);
    await loadTransactions();
  }

  /// Delete
  Future<void> delete(String id) async {
    await deleteTransactionUseCase(id);
    await loadTransactions();
  }

  /// Set filter
  void setFilter(String filter) {
    state = state.copyWith(filter: filter);
  }
}

extension TransactionCalculations on TransactionNotifier {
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

  double get totalIncome {
    return filteredTransactions
        .where((tx) => tx.type == 'income')
        .fold(0, (sum, tx) => sum + tx.amount);
  }

  double get totalExpense {
    return filteredTransactions
        .where((tx) => tx.type == 'expense')
        .fold(0, (sum, tx) => sum + tx.amount);
  }

  double get balance {
    return totalIncome - totalExpense;
  }
}