import 'package:mexpense/features/transactions/domain/entities/transaction.dart';

class TransactionModel extends Transaction{
  TransactionModel({
    required super.id,
    required super.type,
    required super.amount,
    required super.category,
    required super.date,
    required super.note,
  });

  factory TransactionModel.fromMap(Map<String, dynamic> map){
    return TransactionModel(
      id: map['id'],
      type: map['type'],
      amount: map['amount'],
      category: map['category'],
      date: DateTime.parse(map['date']),
      note: map['note'],
    );
  }

  Map<String, dynamic> toMap(){
      return {
        'id': id,
        'type': type,
        'amount': amount,
        'category': category,
        'date': date.toIso8601String(),
        'note': note,
      };
    }
}