import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/transactions/data/datasources/transaction_local_datasource.dart';
import '../../features/transactions/data/repositories/transaction_repository_impl.dart';
import '../../features/transactions/domain/repositories/transaction_repository.dart';
import '../../features/transactions/domain/usecases/add_transaction.dart';
import '../../features/transactions/domain/usecases/get_transactions.dart';
import '../../features/transactions/domain/usecases/delete_transaction.dart';
import '../db/database_helper.dart';

// database
final databaseProvider = Provider<DatabaseHelper>((ref) {
  return DatabaseHelper();
});

// datasource
final transactionLocalDataSourceProvider =
    Provider<TransactionLocalDataSource>((ref) {
  final db = ref.read(databaseProvider);
  return TransactionLocalDataSource(db);
});

// repository
final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  final ds = ref.read(transactionLocalDataSourceProvider);
  return TransactionRepositoryImpl(ds);
});

// usecase
final addTransactionProvider = Provider<AddTransaction>((ref) {
  final repo = ref.read(transactionRepositoryProvider);
  return AddTransaction(repo);
});

final getTransactionsProvider = Provider<GetTransactions>((ref) {
  final repo = ref.read(transactionRepositoryProvider);
  return GetTransactions(repo);
});

final deleteTransactionProvider = Provider<DeleteTransaction>((ref) {
  final repo = ref.read(transactionRepositoryProvider);
  return DeleteTransaction(repo);
});