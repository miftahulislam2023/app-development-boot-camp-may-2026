import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mexpense/features/transactions/presentation/providers/transaction_notifier.dart';
import 'package:mexpense/features/transactions/presentation/providers/transaction_state.dart';
import 'package:mexpense/features/transactions/presentation/screens/add_transaction_screen.dart';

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

    /// Load data once when screen opens
    Future.microtask(() {
      ref.read(transactionProvider.notifier).loadTransactions();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(transactionProvider);
    final notifier = ref.read(transactionProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text("MExpense"),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddTransactionScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: RefreshIndicator(
        onRefresh: () => notifier.loadTransactions(),
        child: Column(
          children: [
            _buildSummary(notifier),
            _buildFilters(state, notifier),
            const SizedBox(height: 8),
            Expanded(
              child: state.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _buildTransactionList(notifier),
            ),
          ],
        ),
      ),
    );
  }

  /// ----------------------
  /// Summary Section
  /// ----------------------
  Widget _buildSummary(TransactionNotifier notifier) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text("Current Balance"),
                  const SizedBox(height: 8),
                  Text(
                    "৳ ${notifier.balance.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _summaryCard(
                  "Income",
                  notifier.totalIncome,
                  Colors.green,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _summaryCard(
                  "Expense",
                  notifier.totalExpense,
                  Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryCard(String title, double amount, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(title),
            const SizedBox(height: 6),
            Text(
              "৳ ${amount.toStringAsFixed(2)}",
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ----------------------
  /// Filters
  /// ----------------------
  Widget _buildFilters(TransactionState state, TransactionNotifier notifier) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _filterChip("7d", state.filter, notifier),
        _filterChip("30d", state.filter, notifier),
        _filterChip("all", state.filter, notifier),
      ],
    );
  }

  Widget _filterChip(
      String value, String current, TransactionNotifier notifier) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(
        label: Text(value),
        selected: current == value,
        onSelected: (_) {
          notifier.setFilter(value);
        },
      ),
    );
  }

  /// ----------------------
  /// Transaction List
  /// ----------------------
  Widget _buildTransactionList(TransactionNotifier notifier) {
    final transactions = notifier.filteredTransactions;

    if (transactions.isEmpty) {
      return const Center(child: Text("No transactions yet"));
    }

    return ListView.builder(
      itemCount: transactions.length,
      itemBuilder: (context, index) {
        final tx = transactions[index];
        final isIncome = tx.type == 'income';

        return ListTile(
          leading: CircleAvatar(
            backgroundColor:
                isIncome ? Colors.green.shade100 : Colors.red.shade100,
            child: Icon(
              isIncome ? Icons.arrow_downward : Icons.arrow_upward,
              color: isIncome ? Colors.green : Colors.red,
            ),
          ),
          title: Text(tx.category),
          subtitle: Text(
            "${tx.date.toLocal()}".split(' ')[0],
          ),
          trailing: Text(
            "${isIncome ? '+' : '-'} ৳${tx.amount}",
            style: TextStyle(
              color: isIncome ? Colors.green : Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      },
    );
  }
}