import 'package:mexpense/core/db/database_helper.dart';
import 'package:mexpense/features/transactions/data/models/transaction_model.dart';
import 'package:sqflite/sqflite.dart';

class TransactionLocalDataSource {
  final DatabaseHelper _dbHelper;

  TransactionLocalDataSource(this._dbHelper);
  
  Future<void> addTransaction(TransactionModel transaction) async {
    final db = await _dbHelper.database;
    await db.insert(
      "transactions",
      transaction.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace
      );
  }

  Future<List<TransactionModel>> getTransactions() async {
    final db = await _dbHelper.database;
    final List<Map<String, Object?>> transactions = await db.query(
      "transactions",
      orderBy: 'date DESC',
    );

    return transactions.map((map) => TransactionModel.fromMap(map)).toList();
  }

  Future<void> deleteTransaction(String id) async {
    final db = await _dbHelper.database;

    await db.delete(
      'transactions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

}