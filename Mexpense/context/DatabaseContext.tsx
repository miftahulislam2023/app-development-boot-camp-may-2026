import React, { createContext, useContext, useEffect, useState } from 'react';
import * as SQLite from 'expo-sqlite';

interface Transaction {
  id: number;
  title: string;
  amount: number;
  category: string;
  type: 'income' | 'expense';
  date: string;
  note?: string;
}

interface Budget {
  id: number;
  category: string;
  amount: number;
  period: string;
}

interface DatabaseContextType {
  transactions: Transaction[];
  budgets: Budget[];
  addTransaction: (transaction: Omit<Transaction, 'id'>) => Promise<void>;
  updateTransaction: (id: number, transaction: Omit<Transaction, 'id'>) => Promise<void>;
  deleteTransaction: (id: number) => Promise<void>;
  updateBudget: (budget: Omit<Budget, 'id'>) => Promise<void>;
  refreshData: () => Promise<void>;
}

const DatabaseContext = createContext<DatabaseContextType | undefined>(undefined);

export const DatabaseProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [db, setDb] = useState<SQLite.SQLiteDatabase | null>(null);
  const [transactions, setTransactions] = useState<Transaction[]>([]);
  const [budgets, setBudgets] = useState<Budget[]>([]);

  useEffect(() => {
    const initDb = async () => {
      const database = await SQLite.openDatabaseAsync('mexpense.db');
      setDb(database);

      await database.execAsync(`
        PRAGMA journal_mode = WAL;
        CREATE TABLE IF NOT EXISTS transactions (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT NOT NULL,
          amount REAL NOT NULL,
          category TEXT NOT NULL,
          type TEXT NOT NULL,
          date TEXT NOT NULL,
          note TEXT
        );
        CREATE TABLE IF NOT EXISTS budgets (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          category TEXT NOT NULL UNIQUE,
          amount REAL NOT NULL,
          period TEXT NOT NULL
        );
      `);
      
      // Load initial data
      await loadData(database);
    };

    initDb();
  }, []);

  const loadData = async (database: SQLite.SQLiteDatabase) => {
    const allTransactions = await database.getAllAsync<Transaction>('SELECT * FROM transactions ORDER BY date DESC');
    const allBudgets = await database.getAllAsync<Budget>('SELECT * FROM budgets');
    setTransactions(allTransactions);
    setBudgets(allBudgets);
  };

  const refreshData = async () => {
    if (db) await loadData(db);
  };

  const addTransaction = async (transaction: Omit<Transaction, 'id'>) => {
    if (!db) return;
    await db.runAsync(
      'INSERT INTO transactions (title, amount, category, type, date, note) VALUES (?, ?, ?, ?, ?, ?)',
      [transaction.title, transaction.amount, transaction.category, transaction.type, transaction.date, transaction.note || '']
    );
    await refreshData();
  };

  const updateTransaction = async (id: number, transaction: Omit<Transaction, 'id'>) => {
    if (!db) return;
    await db.runAsync(
      'UPDATE transactions SET title = ?, amount = ?, category = ?, type = ?, date = ?, note = ? WHERE id = ?',
      [transaction.title, transaction.amount, transaction.category, transaction.type, transaction.date, transaction.note || '', id]
    );
    await refreshData();
  };

  const deleteTransaction = async (id: number) => {
    if (!db) return;
    await db.runAsync('DELETE FROM transactions WHERE id = ?', [id]);
    await refreshData();
  };

  const updateBudget = async (budget: Omit<Budget, 'id'>) => {
    if (!db) return;
    await db.runAsync(
      'INSERT OR REPLACE INTO budgets (category, amount, period) VALUES (?, ?, ?)',
      [budget.category, budget.amount, budget.period]
    );
    await refreshData();
  };

  return (
    <DatabaseContext.Provider value={{ transactions, budgets, addTransaction, updateTransaction, deleteTransaction, updateBudget, refreshData }}>
      {children}
    </DatabaseContext.Provider>
  );
};

export const useDatabase = () => {
  const context = useContext(DatabaseContext);
  if (!context) {
    throw new Error('useDatabase must be used within a DatabaseProvider');
  }
  return context;
};
