import 'package:flutter/material.dart' hide FilterChip;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:mexpense/core/constants/categories.dart';
import 'package:mexpense/core/theme/app_colors.dart';
import 'package:mexpense/core/theme/app_radius.dart';
import 'package:mexpense/core/theme/app_spacing.dart';
import 'package:mexpense/core/theme/app_text_styles.dart';
import 'package:mexpense/features/transactions/presentation/providers/transaction_notifier.dart';
import 'package:mexpense/features/transactions/presentation/providers/transaction_provider.dart';
import 'package:mexpense/features/transactions/presentation/providers/transaction_state.dart';
import 'package:mexpense/features/transactions/presentation/screens/add_transaction_screen.dart';
import 'package:mexpense/features/transactions/presentation/screens/custom_bottom_nav.dart';
import 'package:mexpense/features/transactions/presentation/widgets/expense_chart.dart';
import 'package:mexpense/features/transactions/presentation/widgets/filter_chip.dart';

class AnalyticalScreen extends ConsumerStatefulWidget {
  const AnalyticalScreen({super.key});

  @override
  ConsumerState<AnalyticalScreen> createState() => _AnalyticalScreenState();
}

class _AnalyticalScreenState extends ConsumerState<AnalyticalScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(transactionProvider.notifier).loadTransactions();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(transactionProvider);
    final notifier = ref.read(transactionProvider.notifier);
    final transactionsbyCategory = notifier.filteredByCategory;
    final categoryTotal = transactionsbyCategory.fold<double>(
      0.0,
      (sum, entry) => sum + ((entry['amount'] as num?)?.toDouble() ?? 0.0),
    );

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Analytics',
          style: AppTextStyles.displayMedium.copyWith(
            color: AppColors.onBackground,
          ),
        ),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: SafeArea(
        child: state.isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(children: [ExpenseCard(notifier: notifier)]),
                    const SizedBox(height: AppSpacing.md),
                    _FilterBar(state: state, notifier: notifier),
                    const SizedBox(height: AppSpacing.md),
                    _AnalyticsCard(
                      title: 'Expense chart',
                      child: ExpenseChart(
                        transactionsbyCategory: transactionsbyCategory,
                      ),
                    ),
                    _AnalyticsCard(
                      title: 'Category breakdown',
                      child: transactionsbyCategory.isEmpty
                          ? Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: AppSpacing.lg,
                              ),
                              child: Text(
                                'Alhamdulillah Akhii, No expense yet',
                                style: AppTextStyles.bodyMedium.copyWith(
                                  color: AppColors.outline,
                                ),
                              ),
                            )
                          : Column(
                              children: [
                                for (int i = 0; i < transactionsbyCategory.length; i++)
                                  _PieCategoryRow(
                                    category: transactionsbyCategory[i]['category'] as String,
                                    amount:
                                        (transactionsbyCategory[i]['amount'] as num?)?.toDouble() ??
                                        0.0,
                                    total: categoryTotal,
                                    index: i,
                                    length: transactionsbyCategory.length,
                                  ),
                              ],
                            ),
                    ),
                  ],
                ),
              ),
      ),
      bottomNavigationBar: CustomBottomNav(
        onHomeTap: () => Navigator.maybePop(context),
        onAddTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
          );
        },
        onAnalyticsTap: () {},
        isAnalyticsActive: true,
      ),
    );
  }
}

class _PieCategoryRow extends StatelessWidget {
  final String category;
  final double amount;
  final double total;
  final int index;
  final int length;

  const _PieCategoryRow({
    required this.category,
    required this.amount,
    required this.total,
    required this.index,
    required this.length,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = total <= 0 ? 0.0 : (amount / total) * 100;
    final icon = _iconForCategory(category);
    final categoryColor = _categoryColor(category);

    return Container(
      padding: const EdgeInsets.only(top: AppSpacing.md, bottom: AppSpacing.md),
      decoration: BoxDecoration(
        border: (index != length - 1) ? Border(
          bottom: BorderSide(
            color: AppColors.surfaceContainer,
          ),
        ) : Border(
          bottom: BorderSide(
            color: AppColors.onPrimary,
          ),
        ),
        color: AppColors.onPrimary,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: categoryColor.withAlpha(30),
              shape: BoxShape.circle,
            ),
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: HugeIcon(
                icon: icon,
                color: categoryColor,
                size: 18,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category,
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
                  '${percentage.toStringAsFixed(2)}%',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF3D4A3E),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Text(
            '৳${amount.toStringAsFixed(2)}',
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              fontFamily: 'Manrope',
              color: _categoryColor(category),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Color _categoryColor(String category) {
    try {
      final match = expenseCategories.firstWhere((c) => c.label == category);
      return match.color;
    } catch (_) {
      try {
        final match = incomeCategories.firstWhere((c) => c.label == category);
        return match.color;
      } catch (_) {
        try {
          final match = expenseCategories.firstWhere((c) => c.id == category);
          return match.color;
        } catch (_) {
          try {
            final match = incomeCategories.firstWhere((c) => c.id == category);
            return match.color;
          } catch (_) {
            return Color(0xFF95a5a6);
          }
        }
      }
    }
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

class _FilterBar extends StatelessWidget {
  final TransactionState state;
  final TransactionNotifier notifier;

  const _FilterBar({required this.state, required this.notifier});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        FilterChip(
          label: '7 days',
          value: '7d',
          current: state.filter,
          onSelected: () => notifier.setFilter('7d'),
        ),
        const SizedBox(width: AppSpacing.sm),
        FilterChip(
          label: '30 days',
          value: '30d',
          current: state.filter,
          onSelected: () => notifier.setFilter('30d'),
        ),
        const SizedBox(width: AppSpacing.sm),
        FilterChip(
          label: 'All',
          value: 'all',
          current: state.filter,
          onSelected: () => notifier.setFilter('all'),
        ),
      ],
    );
  }
}

class _AnalyticsCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _AnalyticsCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: AppSpacing.md, left: AppSpacing.md, right: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.onPrimary,
        borderRadius: title == 'Expense chart' ?
          AppRadius.lg.copyWith(
          bottomRight: Radius.zero,
          bottomLeft: Radius.zero,
        ) : AppRadius.lg.copyWith(
          topLeft: Radius.zero,
          topRight: Radius.zero,
      ),),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.onBackground,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          child,
        ],
      ),
    );
  }
}

class ExpenseCard extends StatelessWidget {
  final TransactionNotifier notifier;

  const ExpenseCard({required this.notifier, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.expense.withAlpha(20),
        borderRadius: AppRadius.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Total Expense",
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.expense,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            "৳ ${notifier.totalExpense.toStringAsFixed(2)}",
            style: AppTextStyles.numeralLarge,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

