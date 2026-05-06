import React from 'react';
import { View, Text, StyleSheet, SafeAreaView, Alert, KeyboardAvoidingView, Platform, TouchableOpacity } from 'react-native';
import { useRouter } from 'expo-router';
import { Ionicons } from '@expo/vector-icons';
import { Colors, Spacing, Typography } from '../constants/Theme';
import { useDatabase } from '../context/DatabaseContext';
import { TransactionForm } from '../components/TransactionForm';

/**
 * Screen: Add Transaction (Container)
 * Pattern: Container + Compound Component
 * This screen is now just a thin shell — it wires up the
 * TransactionForm compound component to the database action.
 */
export default function AddTransaction() {
  const router = useRouter();
  const { addTransaction } = useDatabase();

  const handleSubmit = async (values: { type: 'income' | 'expense'; amount: string; title: string; category: string; note: string }) => {
    if (!values.amount || !values.title) {
      Alert.alert('Required Fields', 'Please enter both title and amount');
      return;
    }

    await addTransaction({
      title: values.title,
      amount: parseFloat(values.amount),
      category: values.category,
      type: values.type,
      date: new Date().toISOString(),
      note: values.note,
    });

    router.back();
  };

  return (
    <SafeAreaView style={styles.container}>
      <KeyboardAvoidingView
        behavior={Platform.OS === 'ios' ? 'padding' : 'height'}
        style={{ flex: 1 }}
      >
        {/* Header */}
        <View style={styles.header}>
          <TouchableOpacity onPress={() => router.back()} style={styles.backButton}>
            <Ionicons name="close" size={28} color={Colors.primary} />
          </TouchableOpacity>
          <Text style={styles.headerTitle}>Add Transaction</Text>
          <View style={{ width: 40 }} />
        </View>

        {/* Compound Form — handles its own internal state */}
        <TransactionForm onSubmit={handleSubmit}>
          <TransactionForm.TypeToggle />
          <TransactionForm.AmountInput />
          <TransactionForm.TitleInput />
          <TransactionForm.CategoryPicker />
          <TransactionForm.NoteInput />
        </TransactionForm>
      </KeyboardAvoidingView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.surface },
  header: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    padding: Spacing.md,
    borderBottomWidth: 1,
    borderBottomColor: Colors.surfaceContainer,
  },
  headerTitle: { ...Typography.bodyLarge, fontWeight: '700' as const, color: Colors.primary },
  backButton: { padding: Spacing.xs },
});
