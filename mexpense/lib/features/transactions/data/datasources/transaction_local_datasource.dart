import 'package:mexpense/core/db/database_helper.dart';
import 'package:mexpense/features/transactions/data/models/transaction_model.dart';
import 'package:sqflite/sqflite.dart';

class TransactionLocalDataSource {
  final DatabaseHelper _dbHelper;

  TransactionLocalDataSource(this._dbHelper);
  
  Future<void> addTransaction(TransactionModel transaction) async {
    final db = await _dbHelper.database;
    db.insert(
      "transactions",
      transaction.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace
      );
  }

  Future<List<TransactionModel>> getTransactions() async {
    final db = await _dbHelper.database;
    final List<Map<String, Object?>> transactions = await db.query("transactions");
    return transactions.map((map) => TransactionModel.fromMap(map)).toList();
  }

  /// Update transaction
  Future<void> updateTransaction(TransactionModel transaction) async {
    final db = await _dbHelper.database;

    await db.update(
      'transactions',
      transaction.toMap(),
      where: 'id = ?',
      whereArgs: [transaction.id],
    );
  }

  /// Delete transaction
  Future<void> deleteTransaction(String id) async {
    final db = await _dbHelper.database;

    await db.delete(
      'transactions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Get transactions by date range (for filters like 7d, 30d)
  Future<List<TransactionModel>> getTransactionsByDateRange(
    DateTime start,
    DateTime end,
  ) async {
    final db = await _dbHelper.database;

    final List<Map<String, dynamic>> maps = await db.query(
      'transactions',
      where: 'date BETWEEN ? AND ?',
      whereArgs: [
        start.toIso8601String(),
        end.toIso8601String(),
      ],
      orderBy: 'date DESC',
    );

    return maps
        .map((map) => TransactionModel.fromMap(map))
        .toList();
  }

  /// Get transactions by type (income / expense)
  Future<List<TransactionModel>> getTransactionsByType(String type) async {
    final db = await _dbHelper.database;

    final List<Map<String, dynamic>> maps = await db.query(
      'transactions',
      where: 'type = ?',
      whereArgs: [type],
      orderBy: 'date DESC',
    );

    return maps
        .map((map) => TransactionModel.fromMap(map))
        .toList();
  }

}