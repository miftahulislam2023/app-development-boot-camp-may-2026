import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/transaction.dart';
import '../../domain/usecases/add_transaction.dart';
import '../../domain/usecases/get_transactions.dart';
import '../../domain/usecases/update_transaction.dart';
import '../../domain/usecases/delete_transaction.dart';

/// ----------------------
/// STATE
/// ----------------------
class TransactionState {
  final List<Transaction> transactions;
  final bool isLoading;
  final String filter; // '7d', '30d', 'all'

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