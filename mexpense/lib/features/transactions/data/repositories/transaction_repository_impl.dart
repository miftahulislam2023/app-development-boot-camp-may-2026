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
  Future<void> deleteTransaction(String id) async {
    await localDataSource.deleteTransaction(id);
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