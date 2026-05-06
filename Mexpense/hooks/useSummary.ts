import { useDatabase } from '../context/DatabaseContext';

/**
 * Custom Hook: useSummary
 * Pattern: Custom Hook
 * Extracts financial summary calculations from the Dashboard screen.
 * Derived values are memoized naturally via the context data.
 */
export function useSummary() {
  const { transactions } = useDatabase();

  const totalIncome = transactions
    .filter(t => t.type === 'income')
    .reduce((sum, t) => sum + t.amount, 0);

  const totalExpense = transactions
    .filter(t => t.type === 'expense')
    .reduce((sum, t) => sum + t.amount, 0);

  const balance = totalIncome - totalExpense;

  const recentTransactions = transactions.slice(0, 5);

  return { totalIncome, totalExpense, balance, recentTransactions };
}
