import { useDatabase } from '../context/DatabaseContext';

export interface BudgetStatus {
  category: string;
  spent: number;
  limit: number;
  percentage: number;
  isOver: boolean;
  remaining: number;
}

/**
 * Custom Hook: useBudgetStatus
 * Pattern: Custom Hook
 * Encapsulates all budget calculation logic so the Budget screen
 * doesn't need to know how spent/remaining amounts are derived.
 */
export function useBudgetStatus(categories: string[]): BudgetStatus[] {
  const { transactions, budgets } = useDatabase();

  return categories.map(category => {
    const budget = budgets.find(b => b.category === category);
    const spent = transactions
      .filter(t => t.category === category && t.type === 'expense')
      .reduce((sum, t) => sum + t.amount, 0);

    const limit = budget ? budget.amount : 0;
    const percentage = limit > 0 ? Math.min((spent / limit) * 100, 100) : 0;
    const isOver = spent > limit && limit > 0;
    const remaining = limit - spent;

    return { category, spent, limit, percentage, isOver, remaining };
  });
}
