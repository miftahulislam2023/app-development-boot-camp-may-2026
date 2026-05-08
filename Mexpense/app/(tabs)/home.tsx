import React from 'react';
import { View, Text, StyleSheet, ScrollView, TouchableOpacity, SafeAreaView } from 'react-native';
import { useRouter } from 'expo-router';
import { Ionicons } from '@expo/vector-icons';
import { Colors, Spacing, Typography } from '../../constants/Theme';
import { useSummary } from '../../hooks/useSummary';
import { BalanceSummaryCard } from '../../components/BalanceSummaryCard';
import { TransactionItem } from '../../components/TransactionItem';

/**
 * Screen: Dashboard (Container)
 * Pattern: Container / Presentational
 * This screen only fetches data (via useSummary hook) and composes
 * presentational components. Zero inline business logic.
 */
export default function Dashboard() {
  const router = useRouter();
  const { totalIncome, totalExpense, balance, recentTransactions } = useSummary();

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView contentContainerStyle={styles.scrollContent}>

        {/* Header */}
        <View style={styles.header}>
          <View>
            <Text style={styles.welcomeText}>Welcome back,</Text>
            <Text style={styles.brandText}>MExpense</Text>
          </View>
          <TouchableOpacity style={styles.profileButton}>
            <Ionicons name="person-circle-outline" size={32} color={Colors.primary} />
          </TouchableOpacity>
        </View>

        {/* Balance Card — Presentational */}
        <BalanceSummaryCard
          balance={balance}
          totalIncome={totalIncome}
          totalExpense={totalExpense}
        />

        {/* Recent Transactions */}
        <View style={styles.sectionHeader}>
          <Text style={styles.sectionTitle}>Recent Transactions</Text>
          <TouchableOpacity onPress={() => router.push('/history')}>
            <Text style={styles.seeAllText}>See All</Text>
          </TouchableOpacity>
        </View>

        {recentTransactions.length === 0 ? (
          <View style={styles.emptyState}>
            <Ionicons name="receipt-outline" size={48} color={Colors.outline} />
            <Text style={styles.emptyText}>No transactions yet. Start tracking!</Text>
          </View>
        ) : (
          recentTransactions.map(item => (
            <TransactionItem 
              key={item.id} 
              transaction={item} 
              onPress={(t) => router.push({ pathname: '/edit' as any, params: { id: t.id } })}
            />
          ))
        )}
      </ScrollView>

      {/* FAB */}
      <TouchableOpacity style={styles.fab} onPress={() => router.push('/add')}>
        <Ionicons name="add" size={32} color={Colors.white} />
      </TouchableOpacity>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  scrollContent: { padding: Spacing.containerMargin, paddingBottom: 100 },
  header: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: Spacing.xl,
  },
  welcomeText: { ...Typography.bodyMedium, color: Colors.onSurfaceVariant },
  brandText: { ...Typography.displayMedium, color: Colors.primary },
  profileButton: { padding: Spacing.xs },
  sectionHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: Spacing.md,
  },
  sectionTitle: { ...Typography.displayMedium, fontSize: 20, color: Colors.primary },
  seeAllText: { ...Typography.labelMedium, color: Colors.secondary },
  emptyState: {
    alignItems: 'center',
    justifyContent: 'center',
    paddingVertical: Spacing.xl,
  },
  emptyText: { ...Typography.bodyMedium, color: Colors.outline, marginTop: Spacing.sm },
  fab: {
    position: 'absolute',
    bottom: Spacing.xl,
    right: Spacing.xl,
    width: 64,
    height: 64,
    borderRadius: 32,
    backgroundColor: Colors.secondary,
    justifyContent: 'center',
    alignItems: 'center',
    elevation: 8,
    shadowColor: Colors.secondary,
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.3,
    shadowRadius: 8,
  },
});
