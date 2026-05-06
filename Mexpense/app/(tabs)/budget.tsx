import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView, SafeAreaView } from 'react-native';
import { Colors, Spacing, Typography } from '../../constants/Theme';
import { useDatabase } from '../../context/DatabaseContext';
import { useBudgetStatus } from '../../hooks/useBudgetStatus';
import { BudgetCard } from '../../components/BudgetCard';

const CATEGORIES = ['Food & Drinks', 'Transport', 'Shopping', 'Entertainment', 'Others'];

/**
 * Screen: Budget (Container)
 * Pattern: Container / Presentational + Custom Hook
 * All budget calculations live in useBudgetStatus.
 * This screen only manages the editing UI state.
 */
export default function Budget() {
  const { updateBudget } = useDatabase();
  const budgetStatuses = useBudgetStatus(CATEGORIES);

  const [editingCategory, setEditingCategory] = useState<string | null>(null);
  const [editValue, setEditValue] = useState('');

  const handleEditStart = (category: string) => {
    setEditingCategory(category);
    setEditValue('');
  };

  const handleEditConfirm = async (category: string) => {
    if (!editValue) return;
    await updateBudget({ category, amount: parseFloat(editValue), period: 'monthly' });
    setEditingCategory(null);
    setEditValue('');
  };

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView contentContainerStyle={styles.scrollContent}>
        <View style={styles.header}>
          <Text style={styles.headerTitle}>Budgeting</Text>
          <Text style={styles.headerSubtitle}>Manage your spending limits</Text>
        </View>

        {budgetStatuses.map(status => (
          <BudgetCard
            key={status.category}
            status={status}
            isEditing={editingCategory === status.category}
            editValue={editValue}
            onEditValueChange={setEditValue}
            onEditStart={() => handleEditStart(status.category)}
            onEditConfirm={() => handleEditConfirm(status.category)}
          />
        ))}
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  scrollContent: { padding: Spacing.containerMargin },
  header: { marginBottom: Spacing.xl },
  headerTitle: { ...Typography.displayMedium, color: Colors.primary },
  headerSubtitle: { ...Typography.bodyMedium, color: Colors.onSurfaceVariant },
});
