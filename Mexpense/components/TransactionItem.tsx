import React from 'react';
import { View, Text, StyleSheet, TouchableOpacity } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { Colors, Spacing, Typography, Radius } from '../constants/Theme';

interface Transaction {
  id: number;
  title: string;
  amount: number;
  category: string;
  type: 'income' | 'expense';
  date: string;
}

interface TransactionItemProps {
  transaction: Transaction;
  onDelete?: (id: number) => void;
  onPress?: (transaction: Transaction) => void;
  showDelete?: boolean;
}

/**
 * Presentational Component: TransactionItem
 * Pattern: Container / Presentational
 * Knows nothing about the database. Receives pure data via props.
 * Used in both the Dashboard (home.tsx) and History (history.tsx) screens.
 */
export function TransactionItem({ transaction, onDelete, onPress, showDelete = false }: TransactionItemProps) {
  const isIncome = transaction.type === 'income';
  const iconColor = isIncome ? Colors.income : Colors.expense;
  const bgColor = isIncome ? Colors.income + '15' : Colors.expense + '15';

  return (
    <TouchableOpacity 
      style={styles.container} 
      onPress={() => onPress?.(transaction)}
      activeOpacity={0.7}
    >
      <View style={[styles.icon, { backgroundColor: bgColor }]}>
        <Ionicons
          name={isIncome ? 'cash-outline' : 'cart-outline'}
          size={24}
          color={iconColor}
        />
      </View>

      <View style={styles.details}>
        <Text style={styles.title} numberOfLines={1}>{transaction.title}</Text>
        <Text style={styles.meta}>
          {transaction.category} • {new Date(transaction.date).toLocaleDateString()}
        </Text>
      </View>

      <View style={styles.trailing}>
        <Text style={[styles.amount, { color: iconColor }]}>
          {isIncome ? '+' : '-'}${transaction.amount.toLocaleString()}
        </Text>
        {showDelete && onDelete && (
          <TouchableOpacity
            onPress={() => onDelete(transaction.id)}
            style={styles.deleteBtn}
            hitSlop={{ top: 8, bottom: 8, left: 8, right: 8 }}
          >
            <Ionicons name="trash-outline" size={16} color={Colors.outline} />
          </TouchableOpacity>
        )}
      </View>
    </TouchableOpacity>
  );
}

const styles = StyleSheet.create({
  container: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: Colors.surface,
    padding: Spacing.md,
    borderRadius: Radius.lg,
    marginBottom: Spacing.sm,
  },
  icon: {
    width: 48,
    height: 48,
    borderRadius: Radius.md,
    justifyContent: 'center',
    alignItems: 'center',
    marginRight: Spacing.md,
  },
  details: {
    flex: 1,
  },
  title: {
    ...Typography.bodyLarge,
    fontWeight: '600' as const,
    color: Colors.onSurface,
  },
  meta: {
    ...Typography.labelSmall,
    color: Colors.onSurfaceVariant,
    marginTop: 2,
  },
  trailing: {
    alignItems: 'flex-end',
  },
  amount: {
    ...Typography.bodyLarge,
    fontWeight: '700' as const,
  },
  deleteBtn: {
    marginTop: 4,
  },
});
