import React from 'react';
import { View, Text, StyleSheet, FlatList, SafeAreaView } from 'react-native';
import { useRouter } from 'expo-router';
import { Colors, Spacing, Typography } from '../../constants/Theme';
import { useDatabase } from '../../context/DatabaseContext';
import { TransactionItem } from '../../components/TransactionItem';

/**
 * Screen: History (Container)
 * Pattern: Container / Presentational
 * Fetches transactions and delete handler from DB context.
 * Renders the TransactionItem presentational component for each row.
 */
export default function History() {
  const { transactions, deleteTransaction } = useDatabase();
  const router = useRouter();

  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.header}>
        <Text style={styles.headerTitle}>Transaction History</Text>
        <Text style={styles.headerSubtitle}>{transactions.length} records</Text>
      </View>

      <FlatList
        data={transactions}
        keyExtractor={item => item.id.toString()}
        contentContainerStyle={styles.listContent}
        renderItem={({ item }) => (
          <TransactionItem
            transaction={item}
            showDelete
            onDelete={deleteTransaction}
            onPress={(t) => router.push({ pathname: '/edit' as any, params: { id: t.id } })}
          />
        )}
        ListEmptyComponent={
          <View style={styles.emptyState}>
            <Text style={styles.emptyText}>No transactions found.</Text>
          </View>
        }
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  header: {
    padding: Spacing.lg,
    backgroundColor: Colors.surface,
    borderBottomWidth: 1,
    borderBottomColor: Colors.surfaceContainer,
  },
  headerTitle: { ...Typography.displayMedium, color: Colors.primary },
  headerSubtitle: { ...Typography.labelSmall, color: Colors.onSurfaceVariant, marginTop: 2 },
  listContent: { padding: Spacing.md },
  emptyState: { flex: 1, alignItems: 'center', justifyContent: 'center', paddingTop: 60 },
  emptyText: { ...Typography.bodyMedium, color: Colors.outline },
});
