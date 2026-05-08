import React, { useEffect, useState } from 'react';
import { View, Text, StyleSheet, SafeAreaView, Alert, KeyboardAvoidingView, Platform, TouchableOpacity } from 'react-native';
import { useRouter, useLocalSearchParams } from 'expo-router';
import { Ionicons } from '@expo/vector-icons';
import { Colors, Spacing, Typography } from '../constants/Theme';
import { useDatabase } from '../context/DatabaseContext';
import { TransactionForm } from '../components/TransactionForm';

/**
 * Screen: Edit Transaction (Container)
 * Pattern: Container + Compound Component
 * Handles fetching existing data and updating it.
 */
export default function EditTransaction() {
  const router = useRouter();
  const { id } = useLocalSearchParams<{ id: string }>();
  const { transactions, updateTransaction } = useDatabase();
  
  const transaction = transactions.find(t => t.id === parseInt(id));

  if (!transaction) {
    return (
      <SafeAreaView style={styles.container}>
        <View style={styles.errorContainer}>
          <Text style={styles.errorText}>Transaction not found</Text>
          <TouchableOpacity onPress={() => router.back()}>
            <Text style={styles.backLink}>Go Back</Text>
          </TouchableOpacity>
        </View>
      </SafeAreaView>
    );
  }

  const handleSubmit = async (values: { type: 'income' | 'expense'; amount: string; title: string; category: string; note: string }) => {
    if (!values.amount || !values.title) {
      Alert.alert('Required Fields', 'Please enter both title and amount');
      return;
    }

    await updateTransaction(transaction.id, {
      title: values.title,
      amount: parseFloat(values.amount),
      category: values.category,
      type: values.type,
      date: transaction.date, // Keep original date or allow editing? User didn't specify, so keeping it for now.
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
          <Text style={styles.headerTitle}>Edit Transaction</Text>
          <View style={{ width: 40 }} />
        </View>

        {/* Compound Form */}
        <TransactionForm 
          initialValues={{
            type: transaction.type,
            amount: transaction.amount.toString(),
            title: transaction.title,
            category: transaction.category,
            note: transaction.note || '',
          }} 
          onSubmit={handleSubmit}
        >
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
  errorContainer: { flex: 1, justifyContent: 'center', alignItems: 'center' },
  errorText: { ...Typography.bodyLarge, color: Colors.expense, marginBottom: Spacing.md },
  backLink: { ...Typography.labelMedium, color: Colors.secondary },
});
