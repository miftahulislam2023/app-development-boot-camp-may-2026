import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mexpense/core/theme/app_colors.dart';
import 'package:mexpense/core/constants/categories.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:mexpense/features/transactions/domain/entities/transaction.dart';
import 'package:mexpense/features/transactions/presentation/providers/transaction_provider.dart';

class TransactionTile extends ConsumerWidget {
  final Transaction transaction;
  final int index, length;

  const TransactionTile({
    super.key,
    required this.transaction,
    required this.index,
    required this.length,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isIncome = transaction.type == 'income';
    return GestureDetector(
      onTap: () {
        showDialog<void>(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: Row(
                children: [
                  const Expanded(child: Text('Transaction note')),
                ],
              ),
              content: SingleChildScrollView(
                child: Text(transaction.note ?? 'No note'),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Close'),
                ),
                TextButton.icon(
                  icon: const HugeIcon(icon: HugeIcons.strokeRoundedDelete01, color: Colors.red, size: 18),
                  label: const Text('Delete', style: TextStyle(color: Colors.red)),
                  onPressed: () async {
                    Navigator.of(context).pop();
                    await ref.read(transactionProvider.notifier).delete(transaction.id);
                  },
                ),
              ],
            );
          },
        );
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.onPrimary,
        borderRadius: index == 0 ? BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16))
        : index == length - 1 ? BorderRadius.only(bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)) : null,
        border: Border(
          bottom: index == length - 1 ? BorderSide.none : BorderSide(color: Color(0xFFDDE4E6)),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isIncome
                        ? const Color(0x192ECC71)
                        : const Color(0x19FE5C4A),
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: HugeIcon(
                      icon: _iconForCategory(transaction.category),
                      color: isIncome ? AppColors.primaryContainer : AppColors.error,
                      size: 18,
                    ),
                  )
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        transaction.category,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF161D1F),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _formatDate(transaction.date),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF3D4A3E),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 6),
          Flexible(
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                textAlign: TextAlign.right,
                "${isIncome ? '+' : '-'} ৳${transaction.amount}",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Manrope',
                  color: isIncome
                      ? AppColors.primaryContainer
                      : AppColors.error,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();

    if (date.day == now.day &&
        date.month == now.month &&
        date.year == now.year) {
      return "Today";
    }

    return "${date.day}/${date.month}/${date.year}";
  }

  dynamic _iconForCategory(String label) {
    try {
      final match = expenseCategories.firstWhere((c) => c.label == label);
      return match.icon;
    } catch (_) {
      try {
        final match = incomeCategories.firstWhere((c) => c.label == label);
        return match.icon;
      } catch (_) {
        return HugeIcons.strokeRoundedMoneyBag01;
      }
    }
  }
}