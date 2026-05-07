import '../../domain/entities/transaction.dart';

// state
class TransactionState {
  final List<Transaction> transactions;
  final bool isLoading;
  final String filter; // 7, 30, all

  TransactionState({
    required this.transactions,
    required this.isLoading,
    required this.filter,
  });

  factory TransactionState.initial() {
    return TransactionState(
      transactions: [],
      isLoading: false,
      filter: 'all',
    );
  }

  TransactionState copyWith({
    List<Transaction>? transactions,
    bool? isLoading,
    String? filter,
  }) {
    return TransactionState(
      transactions: transactions ?? this.transactions,
      isLoading: isLoading ?? this.isLoading,
      filter: filter ?? this.filter,
    );
  }
}