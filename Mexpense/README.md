# MExpense 💰

A personal expense tracking mobile application built with **React Native** and **Expo**. MExpense helps you track income and expenses, set category budgets, and visualize spending patterns — all with data stored locally on your device.

---

## 📱 Features

- **Onboarding screen** — shown only on first launch
- **Dashboard** — balance summary, income vs. expense overview, recent transactions
- **Transaction History** — full list with swipe-to-delete
- **Stats** — visual spending breakdown by category
- **Budgeting** — set monthly limits per category with progress tracking
- **Add Transaction** — categorized income and expense entry
- **Local-first** — all data persisted in SQLite on-device, nothing leaves your phone

---

## 🚀 Getting Started

### Prerequisites

- Node.js 20+
- Expo CLI
- iOS Simulator (Mac) or Android Emulator

### Install & Run

```bash
# Install dependencies
npm install

# Start the development server
npx expo start
```

Scan the QR code with **Expo Go** or press `i` for iOS simulator / `a` for Android emulator.

---

## 🗂️ Project Structure

```
Mexpense/
│
├── app/                          # Screens (Expo Router — file-based routing)
│   ├── index.tsx                 # Onboarding / entry screen
│   ├── add.tsx                   # Add Transaction screen
│   ├── _layout.tsx               # Root layout (wraps DatabaseProvider)
│   └── (tabs)/                   # Tab group (invisible in URL)
│       ├── _layout.tsx           # Bottom tab navigator
│       ├── home.tsx              # Dashboard screen
│       ├── history.tsx           # Transaction history screen
│       ├── stats.tsx             # Spending insights screen
│       └── budget.tsx            # Budget management screen
│
├── components/                   # Reusable UI components (presentational)
│   ├── TransactionItem.tsx       # Single transaction row
│   ├── BalanceSummaryCard.tsx    # Balance + income/expense card
│   ├── BudgetCard.tsx            # Budget category card with progress bar
│   └── TransactionForm/
│       └── index.tsx             # Compound form component
│
├── hooks/                        # Custom React hooks (business logic)
│   ├── useSummary.ts             # Computes balance, income, expense totals
│   ├── useBudgetStatus.ts        # Computes per-category budget status
│   └── useOnboarding.ts          # Manages first-run detection (SecureStore)
│
├── context/                      # Global state (Provider pattern)
│   └── DatabaseContext.tsx       # SQLite DB access + CRUD operations
│
├── constants/
│   └── Theme.ts                  # Design tokens: Colors, Typography, Spacing, Radius
│
└── assets/                       # Fonts, images, icons
```

---

## 🏗️ Architecture

This project follows a **layered architecture** with a strict separation of concerns:

```
┌─────────────────────────────────────────────┐
│                  Screens                    │  ← Compose hooks + components
│         (app/ — thin containers)            │
└──────────────┬──────────────────────────────┘
               │ uses
┌──────────────▼──────────────────────────────┐
│              Custom Hooks                   │  ← Business logic + data derivation
│            (hooks/)                         │
└──────────────┬──────────────────────────────┘
               │ reads from
┌──────────────▼──────────────────────────────┐
│           Context / Provider                │  ← Global state + SQLite access
│         (context/DatabaseContext)           │
└─────────────────────────────────────────────┘

┌─────────────────────────────────────────────┐
│            Presentational Components        │  ← Pure UI, no data access
│               (components/)                │
└─────────────────────────────────────────────┘

┌─────────────────────────────────────────────┐
│              Design Tokens                  │  ← Colors, Typography, Spacing
│             (constants/Theme.ts)            │
└─────────────────────────────────────────────┘
```

### Core Principle

> **Screens are thin.** They fetch data via hooks, render presentational components, and handle navigation. Zero business logic lives in a screen file.

---

## 🎨 Design System

All visual tokens are defined in `constants/Theme.ts` and derived from the MExpense Stitch design system.

### Color Palette

| Token | Value | Usage |
|---|---|---|
| `primary` | `#0F172A` | Deep Navy — backgrounds, headings |
| `secondary` | `#0D9488` | Teal — interactive elements, accents |
| `income` | `#10B981` | Emerald — income amounts |
| `expense` | `#F43F5E` | Coral — expense amounts, alerts |
| `background` | `#F8F9FF` | App background |
| `surface` | `#FFFFFF` | Cards, sheets |

### Typography Scale

| Style | Font | Size | Weight |
|---|---|---|---|
| `displayLarge` | Manrope | 32px | 700 |
| `displayMedium` | Manrope | 24px | 700 |
| `bodyLarge` | Manrope | 18px | 500 |
| `bodyMedium` | Manrope | 16px | 400 |
| `labelMedium` | Public Sans | 14px | 600 |
| `labelSmall` | Public Sans | 12px | 500 |
| `numberXL` | Manrope | 36px | 800 |

### Spacing System

Based on a 4px baseline grid: `xs(4)` → `sm(8)` → `md(16)` → `lg(24)` → `xl(32)`

---

## 🧩 Design Patterns

### 1. Provider Pattern — `context/DatabaseContext.tsx`

The `DatabaseProvider` wraps the entire app in `_layout.tsx`, making the SQLite database and CRUD operations available to any screen without prop drilling.

```tsx
// app/_layout.tsx
<DatabaseProvider>
  <Stack screenOptions={{ headerShown: false }} />
</DatabaseProvider>

// Any screen or hook
const { transactions, addTransaction } = useDatabase();
```

**Why:** Centralizes all data access. Every screen reads from one source of truth.

---

### 2. Custom Hook Pattern — `hooks/`

Business logic is extracted out of screens into dedicated hooks. Screens stay declarative.

```ts
// hooks/useSummary.ts
export function useSummary() {
  const { transactions } = useDatabase();
  const totalIncome = transactions.filter(t => t.type === 'income').reduce(...);
  const totalExpense = ...;
  return { totalIncome, totalExpense, balance, recentTransactions };
}

// app/(tabs)/home.tsx — no math, just display
const { balance, totalIncome, totalExpense, recentTransactions } = useSummary();
```

| Hook | Responsibility |
|---|---|
| `useSummary` | Derives balance, income total, expense total, recent items |
| `useBudgetStatus` | Calculates spent %, remaining, isOver per category |
| `useOnboarding` | Reads/writes first-run flag from `expo-secure-store` |

---

### 3. Container / Presentational Pattern — `components/`

Components in `components/` are **pure UI**. They receive data as props and know nothing about the database. Screens act as containers that wire data to these components.

```tsx
// components/TransactionItem.tsx — knows nothing about the DB
<TransactionItem transaction={item} showDelete onDelete={deleteTransaction} />

// components/BalanceSummaryCard.tsx — pure display
<BalanceSummaryCard balance={balance} totalIncome={totalIncome} totalExpense={totalExpense} />

// components/BudgetCard.tsx — receives pre-computed BudgetStatus object
<BudgetCard status={status} isEditing={...} onEditStart={...} ... />
```

**Benefits:**
- Components are easily testable in isolation
- The same `TransactionItem` is used in both Dashboard and History screens
- Changing UI doesn't touch business logic and vice versa

---

### 4. Compound Component Pattern — `components/TransactionForm/`

The `TransactionForm` owns all form state internally and shares it via React Context. Sub-components consume that state without any prop drilling. The parent screen simply composes the pieces.

```tsx
// app/add.tsx — reads like a recipe, not a wall of code
<TransactionForm onSubmit={handleSubmit}>
  <TransactionForm.TypeToggle />
  <TransactionForm.AmountInput />
  <TransactionForm.TitleInput />
  <TransactionForm.CategoryPicker />
  <TransactionForm.NoteInput />
</TransactionForm>
```

**Why:** The form can be reused for both Add and Edit flows. Each sub-component accesses the shared form state via a private FormContext — no props needed between siblings.

**Structure inside `TransactionForm/index.tsx`:**
```
TransactionForm (root — owns state, provides FormContext)
  ├── TransactionForm.TypeToggle      (reads type, calls setType)
  ├── TransactionForm.AmountInput     (reads amount, calls setAmount)
  ├── TransactionForm.TitleInput      (reads title, calls setTitle)
  ├── TransactionForm.CategoryPicker  (reads category, calls setCategory)
  └── TransactionForm.NoteInput       (reads note, calls setNote)
```

---

### Patterns Intentionally Avoided

| Pattern | Why Skipped |
|---|---|
| **Render Props** | Replaced by Custom Hooks in modern React |
| **Higher-Order Components (HOC)** | Hooks solve the same problem with less boilerplate |
| **Pub-Sub / Event Bus** | Overkill for a local CRUD app; React Context is sufficient |

---

## 🗄️ Data Layer

### Storage: `expo-sqlite`

All data is stored in a local SQLite database (`mexpense.db`) via `expo-sqlite`.

**Schema:**

```sql
CREATE TABLE transactions (
  id       INTEGER PRIMARY KEY AUTOINCREMENT,
  title    TEXT    NOT NULL,
  amount   REAL    NOT NULL,
  category TEXT    NOT NULL,
  type     TEXT    NOT NULL,   -- 'income' | 'expense'
  date     TEXT    NOT NULL,   -- ISO 8601 string
  note     TEXT
);

CREATE TABLE budgets (
  id       INTEGER PRIMARY KEY AUTOINCREMENT,
  category TEXT    NOT NULL UNIQUE,
  amount   REAL    NOT NULL,
  period   TEXT    NOT NULL    -- 'monthly'
);
```

### First-Run Detection: `expo-secure-store`

Whether the user has completed onboarding is persisted in `expo-secure-store` under the key `hasOnboarded`. This is abstracted entirely behind the `useOnboarding` hook.

---

## 📦 Key Dependencies

| Package | Purpose |
|---|---|
| `expo-router` | File-based navigation |
| `expo-sqlite` | Local relational database |
| `expo-secure-store` | Encrypted key-value storage |
| `@expo/vector-icons` | Ionicons icon set |
| `react-native-safe-area-context` | Safe area insets |
| `react-native-reanimated` | Smooth animations |

---

## 🛣️ Navigation

This app uses **Expo Router** with a file-based routing system.

```
/              → Onboarding screen (app/index.tsx)
/home          → Dashboard (app/(tabs)/home.tsx)
/history       → Transaction history (app/(tabs)/history.tsx)
/stats         → Spending insights (app/(tabs)/stats.tsx)
/budget        → Budget management (app/(tabs)/budget.tsx)
/add           → Add transaction modal (app/add.tsx)
```

> `(tabs)` is a **route group** — it is invisible in the URL. The bottom tab bar is rendered by `app/(tabs)/_layout.tsx`.

---

## 📄 License

MIT — see [LICENSE](./LICENSE) for details.
