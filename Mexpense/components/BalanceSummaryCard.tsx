import React from 'react';
import { View, Text, StyleSheet } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { Colors, Spacing, Typography, Radius } from '../constants/Theme';

interface BalanceSummaryCardProps {
  balance: number;
  totalIncome: number;
  totalExpense: number;
}

/**
 * Presentational Component: BalanceSummaryCard
 * Pattern: Container / Presentational
 * Pure display of financial totals. Receives numbers, renders UI.
 * The parent (Dashboard) fetches and computes the values.
 */
export function BalanceSummaryCard({ balance, totalIncome, totalExpense }: BalanceSummaryCardProps) {
  return (
    <View style={styles.card}>
      <Text style={styles.label}>Total Balance</Text>
      <Text style={styles.amount}>
        ${balance.toLocaleString(undefined, { minimumFractionDigits: 2 })}
      </Text>

      <View style={styles.divider} />

      <View style={styles.row}>
        <SummaryPill
          icon="arrow-down"
          label="Income"
          value={`+$${totalIncome.toLocaleString()}`}
          color={Colors.income}
        />
        <SummaryPill
          icon="arrow-up"
          label="Expense"
          value={`-$${totalExpense.toLocaleString()}`}
          color={Colors.expense}
        />
      </View>
    </View>
  );
}

interface SummaryPillProps {
  icon: keyof typeof import('@expo/vector-icons').Ionicons.glyphMap;
  label: string;
  value: string;
  color: string;
}

function SummaryPill({ icon, label, value, color }: SummaryPillProps) {
  return (
    <View style={styles.pill}>
      <View style={[styles.pillIcon, { backgroundColor: color + '20' }]}>
        <Ionicons name={icon} size={20} color={color} />
      </View>
      <View>
        <Text style={styles.pillLabel}>{label}</Text>
        <Text style={styles.pillValue}>{value}</Text>
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  card: {
    backgroundColor: Colors.primary,
    padding: Spacing.lg,
    borderRadius: Radius.xl,
    marginBottom: Spacing.xl,
    elevation: 4,
    shadowColor: Colors.primary,
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.1,
    shadowRadius: 10,
  },
  label: {
    ...Typography.labelMedium,
    color: Colors.white + '80',
    marginBottom: Spacing.xs,
  },
  amount: {
    ...Typography.numberXL,
    color: Colors.white,
    marginBottom: Spacing.md,
  },
  divider: {
    borderTopWidth: 1,
    borderTopColor: Colors.white + '20',
    marginBottom: Spacing.md,
  },
  row: {
    flexDirection: 'row',
    justifyContent: 'space-between',
  },
  pill: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  pillIcon: {
    width: 32,
    height: 32,
    borderRadius: Radius.full,
    justifyContent: 'center',
    alignItems: 'center',
    marginRight: Spacing.sm,
  },
  pillLabel: {
    ...Typography.labelSmall,
    color: Colors.white + '60',
  },
  pillValue: {
    ...Typography.labelMedium,
    color: Colors.white,
  },
});
