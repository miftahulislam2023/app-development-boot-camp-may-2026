import 'package:mexpense/features/transactions/data/datasources/transaction_local_datasource.dart';
import 'package:mexpense/features/transactions/data/models/transaction_model.dart';
import 'package:mexpense/features/transactions/domain/entities/transaction.dart';
import 'package:mexpense/features/transactions/domain/repositories/transaction_repository.dart';

class TransactionRepositoryImpl implements TransactionRepository{
  final TransactionLocalDataSource localDataSource;

  TransactionRepositoryImpl(this.localDataSource);

  @override
  Future<void> addTransaction(Transaction transaction) async {
    final model = TransactionModel(
      id: transaction.id,
      type: transaction.type,
      amount: transaction.amount,
      category: transaction.category,
      date: transaction.date,
      note: transaction.note
    );
    await localDataSource.addTransaction(model);
  }

  @override
  Future<List<Transaction>> getTransactions() async {
    final models = await localDataSource.getTransactions();

    return models.map(_mapModelToEntity).toList();
  }

  @override
  Future<void> updateTransaction(Transaction transaction) async {
    final model = TransactionModel(
      id: transaction.id,
      type: transaction.type,
      amount: transaction.amount,
      category: transaction.category,
      date: transaction.date,
      note: transaction.note,
    );

    await localDataSource.updateTransaction(model);
  }

  @override
  Future<void> deleteTransaction(String id) async {
    await localDataSource.deleteTransaction(id);
  }

  /// Optional: Filter by date range
  Future<List<Transaction>> getTransactionsByDateRange(
    DateTime start,
    DateTime end,
  ) async {
    final models =
        await localDataSource.getTransactionsByDateRange(start, end);

    return models.map(_mapModelToEntity).toList();
  }

  /// Optional: Filter by type
  Future<List<Transaction>> getTransactionsByType(String type) async {
    final models = await localDataSource.getTransactionsByType(type);

    return models.map(_mapModelToEntity).toList();
  }

  Transaction _mapModelToEntity(Transaction model){
    return Transaction(
      id: model.id,
      type: model.type,
      amount: model.amount,
      category: model.category,
      date: model.date,
      note: model.note
    );
  }
}