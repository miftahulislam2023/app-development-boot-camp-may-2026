import React from 'react';
import { View, Text, StyleSheet, ScrollView, SafeAreaView } from 'react-native';
import { Colors, Spacing, Typography, Radius } from '../../constants/Theme';
import { useDatabase } from '../../context/DatabaseContext';

export default function Stats() {
  const { transactions } = useDatabase();

  const expenseTransactions = transactions.filter(t => t.type === 'expense');
  const totalExpense = expenseTransactions.reduce((sum, t) => sum + t.amount, 0);

  const categoryBreakdown = expenseTransactions.reduce((acc: any, t) => {
    acc[t.category] = (acc[t.category] || 0) + t.amount;
    return acc;
  }, {});

  const sortedCategories = Object.entries(categoryBreakdown)
    .map(([name, value]: [string, any]) => ({ name, value }))
    .sort((a, b) => b.value - a.value);

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView contentContainerStyle={styles.scrollContent}>
        <View style={styles.header}>
          <Text style={styles.headerTitle}>Insights</Text>
          <Text style={styles.headerSubtitle}>Where your money goes</Text>
        </View>

        <View style={styles.totalCard}>
          <Text style={styles.totalLabel}>Total Expenses</Text>
          <Text style={styles.totalAmount}>${totalExpense.toLocaleString(undefined, { minimumFractionDigits: 2 })}</Text>
        </View>

        <Text style={styles.sectionTitle}>Breakdown by Category</Text>

        {sortedCategories.length === 0 ? (
          <View style={styles.emptyState}>
            <Text style={styles.emptyText}>No data available for the selected period.</Text>
          </View>
        ) : (
          sortedCategories.map((item, index) => {
            const percentage = ((item.value / totalExpense) * 100).toFixed(1);
            return (
              <View key={item.name} style={styles.statRow}>
                <View style={styles.statHeader}>
                  <Text style={styles.categoryName}>{item.name}</Text>
                  <Text style={styles.categoryValue}>${item.value.toLocaleString()}</Text>
                </View>
                <View style={styles.barContainer}>
                  <View style={[styles.barFill, { width: `${percentage}%` as any, backgroundColor: Colors.secondary }]} />
                  <Text style={styles.percentageText}>{percentage}%</Text>
                </View>
              </View>
            );
          })
        )}
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: Colors.background,
  },
  scrollContent: {
    padding: Spacing.containerMargin,
  },
  header: {
    marginBottom: Spacing.xl,
  },
  headerTitle: {
    ...Typography.displayMedium,
    color: Colors.primary,
  },
  headerSubtitle: {
    ...Typography.bodyMedium,
    color: Colors.onSurfaceVariant,
  },
  totalCard: {
    backgroundColor: Colors.surface,
    padding: Spacing.xl,
    borderRadius: Radius.xl,
    alignItems: 'center',
    marginBottom: Spacing.xl,
    borderWidth: 1,
    borderColor: Colors.surfaceContainer,
  },
  totalLabel: {
    ...Typography.labelMedium,
    color: Colors.onSurfaceVariant,
    marginBottom: Spacing.xs,
  },
  totalAmount: {
    ...Typography.numberXL,
    color: Colors.expense,
  },
  sectionTitle: {
    ...Typography.displayMedium,
    fontSize: 20,
    color: Colors.primary,
    marginBottom: Spacing.md,
  },
  statRow: {
    backgroundColor: Colors.surface,
    padding: Spacing.md,
    borderRadius: Radius.lg,
    marginBottom: Spacing.sm,
  },
  statHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    marginBottom: Spacing.sm,
  },
  categoryName: {
    ...Typography.bodyMedium,
    fontWeight: '600' as const,
    color: Colors.onSurface,
  },
  categoryValue: {
    ...Typography.bodyMedium,
    fontWeight: '700' as const,
    color: Colors.primary,
  },
  barContainer: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  barFill: {
    height: 12,
    borderRadius: Radius.full,
    marginRight: Spacing.sm,
  },
  percentageText: {
    ...Typography.labelSmall,
    color: Colors.onSurfaceVariant,
    width: 40,
  },
  emptyState: {
    padding: Spacing.xl,
    alignItems: 'center',
  },
  emptyText: {
    ...Typography.bodyMedium,
    color: Colors.outline,
  },
});
