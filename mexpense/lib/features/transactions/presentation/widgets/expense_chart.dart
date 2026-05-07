import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:mexpense/core/constants/categories.dart';
import 'package:mexpense/core/theme/app_colors.dart';
import 'package:mexpense/core/theme/app_radius.dart';
import 'package:mexpense/core/theme/app_spacing.dart';
import 'package:mexpense/core/theme/app_text_styles.dart';

class ExpenseChart extends StatelessWidget {
  final List<Map<String, dynamic>> transactionsbyCategory;

  const ExpenseChart({super.key, required this.transactionsbyCategory});

  @override
  Widget build(BuildContext context) {
    final normalizedEntries = _normalizeEntries(transactionsbyCategory);
    final sections = _buildSections(normalizedEntries);

    if (sections.isEmpty) {
      return const _EmptyChartState(
        message: 'Add an expense to populate this chart.',
      );
    }

    return Column(
      children: [
        SizedBox(
          height: 220,
          child: PieChart(
            PieChartData(
              sectionsSpace: 0.5,
              centerSpaceRadius: 60,
              startDegreeOffset: -90,
              sections: sections,
              pieTouchData: PieTouchData(enabled: false),
            ),
          ),
        ),
      ],
    );
  }

  List<Map<String, dynamic>> _normalizeEntries(List<Map<String, dynamic>> transactions) {
    final entries = transactions.map((m) {
      final raw = m['amount'] ?? m['total'] ?? 0;
      final numVal = raw is num ? raw.toDouble() : double.tryParse(raw?.toString() ?? '0') ?? 0.0;
      return {'category': m['category'] ?? m['name'] ?? 'Unknown', 'amount': numVal};
    }).toList();

    entries.removeWhere((entry) => (entry['amount'] as double) <= 0);
    entries.sort((a, b) => (b['amount'] as double).compareTo(a['amount'] as double));
    return entries;
  }

  List<PieChartSectionData> _buildSections(List<Map<String, dynamic>> entries) {
    if (entries.isEmpty) return [];

    final total = entries.fold<double>(0.0, (sum, entry) => sum + (entry['amount'] as double));
    if (total <= 0) return [];

    return [
      for (var entry in entries)
        PieChartSectionData(
          value: entry['amount'] as double,
          color: _categoryColor(entry['category'] as String),
          radius: 20,
          title: '',
          titleStyle: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.onPrimary,
            fontWeight: FontWeight.w700,
            fontSize: 11,
          ),
        ),
    ];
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
}

class _EmptyChartState extends StatelessWidget {
  final String message;

  const _EmptyChartState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.expense.withAlpha(20),
        borderRadius: AppRadius.md,
      ),
      child: Text(
        message,
        style: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.outline,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}