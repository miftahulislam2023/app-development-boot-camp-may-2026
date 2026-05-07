import 'package:mexpense/features/transactions/domain/entities/transaction.dart';
import 'package:mexpense/features/transactions/domain/repositories/transaction_repository.dart';

class GetTransactions {
  final TransactionRepository repository;
  GetTransactions(this.repository);

  Future<List<Transaction>> call() async {
    return repository.getTransactions();
  }
}