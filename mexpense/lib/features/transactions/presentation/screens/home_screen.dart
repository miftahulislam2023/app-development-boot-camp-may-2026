import 'package:flutter/material.dart' hide FilterChip;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mexpense/core/theme/app_colors.dart';
import 'package:mexpense/core/theme/app_radius.dart';
import 'package:mexpense/core/theme/app_spacing.dart';
import 'package:mexpense/core/theme/app_text_styles.dart';
import 'package:mexpense/features/transactions/presentation/providers/transaction_notifier.dart';
import 'package:mexpense/features/transactions/presentation/providers/transaction_state.dart';
import 'package:mexpense/features/transactions/presentation/screens/analytical_screen.dart';
import 'package:mexpense/features/transactions/presentation/screens/add_transaction_screen.dart';
import 'package:mexpense/features/transactions/presentation/screens/custom_bottom_nav.dart';
import 'package:mexpense/features/transactions/presentation/widgets/filter_chip.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:mexpense/features/transactions/presentation/widgets/summary_card.dart';
import 'package:mexpense/features/transactions/presentation/widgets/transaction_tile.dart';

import '../providers/transaction_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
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
    final transactions = notifier.filteredTransactions;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "MExpense",
          style: AppTextStyles.displayMedium.copyWith(
            color: AppColors.onBackground,
          ),
        ),
        backgroundColor: AppColors.background,
      ),
      body: RefreshIndicator(
        onRefresh: () =>
            ref.read(transactionProvider.notifier).loadTransactions(),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: <Widget>[
            SliverAppBar(
              backgroundColor: AppColors.surface,
              expandedHeight: 315,
              flexibleSpace: FlexibleSpaceBar(
                collapseMode: CollapseMode.parallax,
                background: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    BalanceCard(notifier: notifier),
                    IncomeExpenseRow(notifier: notifier),
                    TimeFilterChips(state: state, notifier: notifier),
                  ],
                ),
              ),
            ),
            state.isLoading
                ? const SliverToBoxAdapter(
                    child: Center(child: CircularProgressIndicator()),
                  )
                : SliverList.builder(
                    itemCount: transactions.length,
                    itemBuilder: (context, index) {
                      final tx = transactions[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                        ),
                        child: TransactionTile(
                          transaction: tx,
                          index: index,
                          length: transactions.length,
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNav(
        onHomeTap: () {},
        onAddTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
          );
        },
        onAnalyticsTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AnalyticalScreen()),
          );
        },
        isAnalyticsActive: false,
      ),
    );
  }
}

// balance card
class BalanceCard extends StatelessWidget {
  final TransactionNotifier notifier;

  const BalanceCard({required this.notifier, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.income.withAlpha(20),
        borderRadius: AppRadius.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "CURRENT BALANCE",
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.primaryContainer,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            "৳ ${notifier.balance.toStringAsFixed(2)}",
            style: AppTextStyles.numeralLarge,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

// income - expense
class IncomeExpenseRow extends StatelessWidget {
  final TransactionNotifier notifier;

  const IncomeExpenseRow({required this.notifier, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Row(
        children: [
          Expanded(
            child: SummaryCard(
              title: "INCOME",
              amount: notifier.totalIncome,
              color: AppColors.primaryContainer,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: SummaryCard(
              title: "EXPENSE",
              amount: notifier.totalExpense,
              color: AppColors.error,
            ),
          ),
        ],
      ),
    );
  }
}

// time filter
class TimeFilterChips extends StatelessWidget {
  final TransactionState state;
  final TransactionNotifier notifier;

  const TimeFilterChips({
    required this.state,
    required this.notifier,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                FilterChip(
                  label: "7 days",
                  value: "7d",
                  current: state.filter,
                  onSelected: () => notifier.setFilter("7d"),
                ),
                const SizedBox(width: AppSpacing.sm),
                FilterChip(
                  label: "30 days",
                  value: "30d",
                  current: state.filter,
                  onSelected: () => notifier.setFilter("30d"),
                ),
                const SizedBox(width: AppSpacing.sm),
                FilterChip(
                  label: "All",
                  value: "all",
                  current: state.filter,
                  onSelected: () => notifier.setFilter("all"),
                ),
              ],
            ),
          ),
          // delete all for current filter
          Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Delete transactions'),
                    content: const Text(
                      'Delete all transactions for the current filter? This cannot be undone.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        child: const Text('Cancel'),
                      ),
                      TextButton.icon(
                        onPressed: () => Navigator.of(context).pop(true),
                        icon: const HugeIcon(
                          icon: HugeIcons.strokeRoundedDelete01,
                          color: Colors.red,
                          size: 18,
                        ),
                        label: const Text(
                          'Delete',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                );

                if (confirmed == true) {
                  await notifier.deleteAllFiltered();
                }
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
                child: HugeIcon(
                  icon: HugeIcons.strokeRoundedDelete01,
                  color: AppColors.expense,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TransactionListSection extends StatelessWidget {
  final TransactionNotifier notifier;

  const TransactionListSection({required this.notifier, super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = notifier.filteredTransactions;

    if (transactions.isEmpty) {
      return Center(
        child: Text(
          "No transactions yet",
          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.outline),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      itemCount: transactions.length,
      itemBuilder: (context, index) {
        final tx = transactions[index];
        return TransactionTile(
          transaction: tx,
          index: index,
          length: transactions.length,
        );
      },
    );
  }
}
