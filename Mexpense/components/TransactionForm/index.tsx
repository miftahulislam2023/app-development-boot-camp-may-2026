import React, { createContext, useContext, useState } from 'react';
import {
  View, Text, StyleSheet, TextInput, TouchableOpacity, ScrollView,
} from 'react-native';
import { Colors, Spacing, Typography, Radius } from '../../constants/Theme';

// ─── Types ────────────────────────────────────────────────────────────────────

export type TransactionType = 'income' | 'expense';

interface FormValues {
  type: TransactionType;
  amount: string;
  title: string;
  category: string;
  note: string;
}

interface TransactionFormContextValue extends FormValues {
  setType: (v: TransactionType) => void;
  setAmount: (v: string) => void;
  setTitle: (v: string) => void;
  setCategory: (v: string) => void;
  setNote: (v: string) => void;
}

const FormContext = createContext<TransactionFormContextValue | undefined>(undefined);

function useFormContext() {
  const ctx = useContext(FormContext);
  if (!ctx) throw new Error('TransactionForm sub-components must be used inside <TransactionForm>');
  return ctx;
}

// ─── Root Compound Component ──────────────────────────────────────────────────

/**
 * Compound Component: TransactionForm
 * Pattern: Compound Component
 * The root owns all form state and shares it via Context.
 * Sub-components consume state without prop drilling.
 * Reusable for both Add and Edit screens.
 */
interface TransactionFormProps {
  initialValues?: Partial<FormValues>;
  onSubmit: (values: FormValues) => void;
  children: React.ReactNode;
}

const CATEGORIES = [
  'Food & Drinks', 'Transport', 'Shopping', 'Entertainment',
  'Health', 'Electronics', 'Housing', 'Income', 'Others',
];

export function TransactionForm({ initialValues, onSubmit, children }: TransactionFormProps) {
  const [type, setType] = useState<TransactionType>(initialValues?.type ?? 'expense');
  const [amount, setAmount] = useState(initialValues?.amount ?? '');
  const [title, setTitle] = useState(initialValues?.title ?? '');
  const [category, setCategory] = useState(initialValues?.category ?? CATEGORIES[0]);
  const [note, setNote] = useState(initialValues?.note ?? '');

  return (
    <FormContext.Provider value={{ type, amount, title, category, note, setType, setAmount, setTitle, setCategory, setNote }}>
      <ScrollView contentContainerStyle={styles.scroll}>
        {children}
        <TouchableOpacity
          style={styles.submitBtn}
          onPress={() => onSubmit({ type, amount, title, category, note })}
        >
          <Text style={styles.submitText}>Save Transaction</Text>
        </TouchableOpacity>
      </ScrollView>
    </FormContext.Provider>
  );
}

// ─── Sub-Components ───────────────────────────────────────────────────────────

TransactionForm.TypeToggle = function TypeToggle() {
  const { type, setType } = useFormContext();
  return (
    <View style={styles.toggleContainer}>
      {(['expense', 'income'] as TransactionType[]).map(t => (
        <TouchableOpacity
          key={t}
          style={[styles.toggleBtn, type === t && (t === 'expense' ? styles.activeExpense : styles.activeIncome)]}
          onPress={() => setType(t)}
        >
          <Text style={[styles.toggleText, type === t && styles.activeToggleText]}>
            {t.charAt(0).toUpperCase() + t.slice(1)}
          </Text>
        </TouchableOpacity>
      ))}
    </View>
  );
};

TransactionForm.AmountInput = function AmountInput() {
  const { amount, setAmount } = useFormContext();
  return (
    <View style={styles.field}>
      <Text style={styles.label}>Amount</Text>
      <View style={styles.amountRow}>
        <Text style={styles.currency}>$</Text>
        <TextInput
          style={styles.amountInput}
          placeholder="0.00"
          keyboardType="numeric"
          value={amount}
          onChangeText={setAmount}
          autoFocus
          placeholderTextColor={Colors.outline}
        />
      </View>
    </View>
  );
};

TransactionForm.TitleInput = function TitleInput() {
  const { title, setTitle } = useFormContext();
  return (
    <View style={styles.field}>
      <Text style={styles.label}>What for?</Text>
      <TextInput
        style={styles.textInput}
        placeholder="e.g. Starbucks Coffee"
        value={title}
        onChangeText={setTitle}
        placeholderTextColor={Colors.outline}
      />
    </View>
  );
};

TransactionForm.CategoryPicker = function CategoryPicker() {
  const { category, setCategory } = useFormContext();
  return (
    <View style={styles.field}>
      <Text style={styles.label}>Category</Text>
      <View style={styles.categoryGrid}>
        {CATEGORIES.map(cat => (
          <TouchableOpacity
            key={cat}
            style={[styles.chip, category === cat && styles.activeChip]}
            onPress={() => setCategory(cat)}
          >
            <Text style={[styles.chipText, category === cat && styles.activeChipText]}>{cat}</Text>
          </TouchableOpacity>
        ))}
      </View>
    </View>
  );
};

TransactionForm.NoteInput = function NoteInput() {
  const { note, setNote } = useFormContext();
  return (
    <View style={styles.field}>
      <Text style={styles.label}>Note (Optional)</Text>
      <TextInput
        style={[styles.textInput, styles.noteInput]}
        placeholder="Add a note..."
        multiline
        value={note}
        onChangeText={setNote}
        placeholderTextColor={Colors.outline}
      />
    </View>
  );
};

// ─── Styles ───────────────────────────────────────────────────────────────────

const styles = StyleSheet.create({
  scroll: {
    padding: Spacing.containerMargin,
    paddingBottom: Spacing.xl * 2,
  },
  toggleContainer: {
    flexDirection: 'row',
    backgroundColor: Colors.background,
    borderRadius: Radius.lg,
    padding: 4,
    marginBottom: Spacing.xl,
  },
  toggleBtn: {
    flex: 1,
    paddingVertical: Spacing.md,
    alignItems: 'center',
    borderRadius: Radius.md,
  },
  activeExpense: { backgroundColor: Colors.expense },
  activeIncome: { backgroundColor: Colors.income },
  toggleText: {
    ...Typography.labelMedium,
    color: Colors.onSurfaceVariant,
  },
  activeToggleText: { color: Colors.white },
  field: { marginBottom: Spacing.lg },
  label: {
    ...Typography.labelMedium,
    color: Colors.onSurfaceVariant,
    marginBottom: Spacing.sm,
  },
  amountRow: {
    flexDirection: 'row',
    alignItems: 'center',
    borderBottomWidth: 2,
    borderBottomColor: Colors.surfaceContainer,
    paddingBottom: Spacing.xs,
  },
  currency: {
    ...Typography.displayLarge,
    color: Colors.primary,
    marginRight: Spacing.xs,
  },
  amountInput: {
    ...Typography.numberXL,
    flex: 1,
    color: Colors.primary,
  },
  textInput: {
    backgroundColor: Colors.background,
    padding: Spacing.md,
    borderRadius: Radius.md,
    ...Typography.bodyMedium,
    color: Colors.onSurface,
  },
  noteInput: { height: 100, textAlignVertical: 'top' },
  categoryGrid: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: Spacing.sm,
  },
  chip: {
    paddingHorizontal: Spacing.md,
    paddingVertical: Spacing.sm,
    borderRadius: Radius.full,
    borderWidth: 1,
    borderColor: Colors.outline + '40',
  },
  activeChip: {
    backgroundColor: Colors.secondary,
    borderColor: Colors.secondary,
  },
  chipText: {
    ...Typography.labelSmall,
    color: Colors.onSurfaceVariant,
  },
  activeChipText: { color: Colors.white },
  submitBtn: {
    marginTop: Spacing.lg,
    backgroundColor: Colors.primary,
    height: 56,
    borderRadius: Radius.lg,
    justifyContent: 'center',
    alignItems: 'center',
  },
  submitText: {
    ...Typography.bodyLarge,
    fontWeight: '700' as const,
    color: Colors.white,
  },
});
