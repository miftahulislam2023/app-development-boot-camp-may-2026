import React from 'react';
import { View, Text, StyleSheet, TextInput, TouchableOpacity } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { Colors, Spacing, Typography, Radius } from '../constants/Theme';
import { BudgetStatus } from '../hooks/useBudgetStatus';

interface BudgetCardProps {
  status: BudgetStatus;
  isEditing: boolean;
  editValue: string;
  onEditValueChange: (val: string) => void;
  onEditStart: () => void;
  onEditConfirm: () => void;
}

// Category icon map for better UX
const CATEGORY_ICONS: Record<string, keyof typeof import('@expo/vector-icons').Ionicons.glyphMap> = {
  'Food & Drinks': 'restaurant-outline',
  'Transport': 'car-outline',
  'Shopping': 'bag-outline',
  'Entertainment': 'film-outline',
  'Others': 'apps-outline',
};

/**
 * Presentational Component: BudgetCard
 * Pattern: Container / Presentational
 * Renders a single budget category with progress. All calculations
 * are done in useBudgetStatus hook; this component just displays them.
 */
export function BudgetCard({
  status,
  isEditing,
  editValue,
  onEditValueChange,
  onEditStart,
  onEditConfirm,
}: BudgetCardProps) {
  const { category, spent, limit, percentage, isOver, remaining } = status;
  const iconName = CATEGORY_ICONS[category] ?? 'apps-outline';

  return (
    <View style={styles.card}>
      {/* Header */}
      <View style={styles.header}>
        <View style={styles.categoryInfo}>
          <View style={styles.iconBox}>
            <Ionicons name={iconName} size={20} color={Colors.secondary} />
          </View>
          <Text style={styles.categoryName}>{category}</Text>
        </View>

        {isEditing ? (
          <View style={styles.editRow}>
            <TextInput
              style={styles.input}
              placeholder="Amount"
              keyboardType="numeric"
              value={editValue}
              onChangeText={onEditValueChange}
              autoFocus
            />
            <TouchableOpacity onPress={onEditConfirm}>
              <Ionicons name="checkmark-circle" size={28} color={Colors.income} />
            </TouchableOpacity>
          </View>
        ) : (
          <TouchableOpacity onPress={onEditStart} style={styles.limitBtn}>
            <Text style={styles.limitText}>{limit > 0 ? `$${limit}` : 'Set Limit'}</Text>
            <Ionicons name="pencil-outline" size={14} color={Colors.outline} />
          </TouchableOpacity>
        )}
      </View>

      {/* Progress Bar */}
      <View style={styles.progressTrack}>
        <View
          style={[
            styles.progressFill,
            {
              width: `${percentage}%` as any,
              backgroundColor: isOver ? Colors.expense : Colors.secondary,
            },
          ]}
        />
      </View>

      {/* Footer */}
      <View style={styles.footer}>
        <Text style={styles.footerText}>
          Spent:{' '}
          <Text style={{ color: isOver ? Colors.expense : Colors.primary, fontWeight: '600' as const }}>
            ${spent.toLocaleString()}
          </Text>
        </Text>
        <Text style={[styles.footerText, styles.footerRight]}>
          {limit > 0
            ? isOver
              ? 'Over budget!'
              : `$${remaining.toLocaleString()} left`
            : 'No limit set'}
        </Text>
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  card: {
    backgroundColor: Colors.surface,
    padding: Spacing.md,
    borderRadius: Radius.lg,
    marginBottom: Spacing.md,
    elevation: 2,
    shadowColor: Colors.primary,
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.05,
    shadowRadius: 5,
  },
  header: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: Spacing.md,
  },
  categoryInfo: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  iconBox: {
    width: 36,
    height: 36,
    borderRadius: Radius.md,
    backgroundColor: Colors.secondary + '15',
    justifyContent: 'center',
    alignItems: 'center',
    marginRight: Spacing.sm,
  },
  categoryName: {
    ...Typography.bodyLarge,
    fontWeight: '600' as const,
    color: Colors.onSurface,
  },
  editRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.sm,
  },
  input: {
    backgroundColor: Colors.background,
    paddingHorizontal: Spacing.sm,
    paddingVertical: 4,
    borderRadius: Radius.sm,
    width: 80,
    ...Typography.labelMedium,
    color: Colors.onSurface,
  },
  limitBtn: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: Colors.background,
    paddingHorizontal: Spacing.sm,
    paddingVertical: 4,
    borderRadius: Radius.sm,
    gap: 4,
  },
  limitText: {
    ...Typography.labelMedium,
    color: Colors.primary,
  },
  progressTrack: {
    height: 8,
    backgroundColor: Colors.surfaceContainer,
    borderRadius: Radius.full,
    overflow: 'hidden',
    marginBottom: Spacing.sm,
  },
  progressFill: {
    height: '100%',
    borderRadius: Radius.full,
  },
  footer: {
    flexDirection: 'row',
    justifyContent: 'space-between',
  },
  footerText: {
    ...Typography.labelSmall,
    color: Colors.onSurfaceVariant,
  },
  footerRight: {
    fontWeight: '600' as const,
  },
});
