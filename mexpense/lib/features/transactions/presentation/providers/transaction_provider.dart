import 'package:flutter_riverpod/legacy.dart';
import 'package:mexpense/core/di/providers.dart';
import 'package:mexpense/features/transactions/presentation/providers/transaction_notifier.dart';
import 'package:mexpense/features/transactions/presentation/providers/transaction_state.dart';

final transactionProvider =
    StateNotifierProvider<TransactionNotifier, TransactionState>((ref) {
  final add = ref.read(addTransactionProvider);
  final get = ref.read(getTransactionsProvider);
  final delete = ref.read(deleteTransactionProvider);

  return TransactionNotifier(
    addTransactionUseCase: add,
    getTransactionsUseCase: get,
    deleteTransactionUseCase: delete,
  );
});