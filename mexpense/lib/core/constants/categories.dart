import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class CategoryItem {
  final String id;
  final String label;
  final dynamic icon;
  final Color color;

  const CategoryItem({
    required this.id,
    required this.label,
    required this.icon,
    required this.color,
  });
}

//expense categories
final List<CategoryItem> expenseCategories = [
  CategoryItem(id: 'rent', label: 'Rent/Mortgage', icon: HugeIcons.strokeRoundedHome01, color: Color(0xFFE74C3C)),
  CategoryItem(id: 'electricity', label: 'Electricity', icon: HugeIcons.strokeRoundedLightbulbOff, color: Color(0xFFF39C12)),
  CategoryItem(id: 'water', label: 'Water', icon: HugeIcons.strokeRoundedWaterfallUp01, color: Color(0xFF3498DB)),
  CategoryItem(id: 'internet', label: 'Internet', icon: HugeIcons.strokeRoundedWifi01, color: Color(0xFF9B59B6)),
  CategoryItem(id: 'groceries', label: 'Groceries', icon: HugeIcons.strokeRoundedShoppingBag01, color: Color(0xFF27AE60)),
  CategoryItem(id: 'health', label: 'Health & Medicine', icon: HugeIcons.strokeRoundedHospital01, color: Color(0xFFE91E63)),
  CategoryItem(id: 'insurance', label: 'Insurance', icon: HugeIcons.strokeRoundedShield01, color: Color(0xFF2196F3)),
  CategoryItem(id: 'education', label: 'Education/Tuition', icon: HugeIcons.strokeRoundedSchool01, color: Color(0xFF00BCD4)),
  CategoryItem(id: 'transportation', label: 'Transportation', icon: HugeIcons.strokeRoundedBus01, color: Color(0xFFFF9800)),
  CategoryItem(id: 'fuel', label: 'Fuel/Gas', icon: HugeIcons.strokeRoundedGasStove, color: Color(0xFFDC7633)),
  CategoryItem(id: 'mobile', label: 'Mobile Bill', icon: HugeIcons.strokeRoundedFlipPhone, color: Color(0xFF8E44AD)),
  CategoryItem(id: 'dining', label: 'Dining Out', icon: HugeIcons.strokeRoundedRestaurant01, color: Color(0xFFC23B22)),
  CategoryItem(id: 'shopping', label: 'Shopping', icon: HugeIcons.strokeRoundedShoppingCart01, color: Color(0xFFC2185B)),
  CategoryItem(id: 'entertainment', label: 'Entertainment', icon: HugeIcons.strokeRoundedFootball, color: Color(0xFF5E35B1)),
  CategoryItem(id: 'personal', label: 'Personal Care', icon: HugeIcons.strokeRoundedShowerHead, color: Color(0xFFFF6F00)),
  CategoryItem(id: 'gifts', label: 'Gifts', icon: HugeIcons.strokeRoundedGift, color: Color(0xFFA1887F)),
  CategoryItem(id: 'travel', label: 'Travel', icon: HugeIcons.strokeRoundedPlane, color: Color(0xFF01579B)),
  CategoryItem(id: 'repair', label: 'Repair/Maintenance', icon: HugeIcons.strokeRoundedGarage, color: Color(0xFF455A64)),
  CategoryItem(id: 'tax', label: 'Tax', icon: HugeIcons.strokeRoundedBook01, color: Color(0xFF7B1FA2)),
  CategoryItem(id: 'debt', label: 'Debt/EMI', icon: HugeIcons.strokeRoundedPayment01, color: Color(0xFFD32F2F)),
  CategoryItem(id: 'savings', label: 'Savings/Investment', icon: HugeIcons.strokeRoundedBank, color: Color(0xFF00695C)),
  CategoryItem(id: 'donation', label: 'Donation', icon: HugeIcons.strokeRoundedPayment02, color: Color(0xFF388E3C)),
  CategoryItem(id: 'others', label: 'Others', icon: HugeIcons.strokeRoundedMore01, color: Color(0xFF616161)),
];

//income categories
final List<CategoryItem> incomeCategories = [
  CategoryItem(id: 'salary', label: 'Salary', icon: HugeIcons.strokeRoundedPayment01, color: Color(0xFF1976D2)),
  CategoryItem(id: 'business', label: 'Business', icon: HugeIcons.strokeRoundedHandBag01, color: Color(0xFF388E3C)),
  CategoryItem(id: 'freelance', label: 'Freelance', icon: HugeIcons.strokeRoundedComputer, color: Color(0xFFE64A19)),
  CategoryItem(id: 'investment', label: 'Investment/Dividends', icon: HugeIcons.strokeRoundedHandBag02, color: Color(0xFFFFA726)),
  CategoryItem(id: 'interest', label: 'Interest (Bank/FDR)', icon: HugeIcons.strokeRoundedBank, color: Color(0xFF0097A7)),
  CategoryItem(id: 'rental', label: 'Rental Income', icon: HugeIcons.strokeRoundedHome01, color: Color(0xFFFFB300)),
  CategoryItem(id: 'bonus', label: 'Bonus', icon: HugeIcons.strokeRoundedGift, color: Color(0xFF7E57C2)),
  CategoryItem(id: 'gifts', label: 'Gifts/Rewards', icon: HugeIcons.strokeRoundedGiftCard, color: Color(0xFFEC407A)),
  CategoryItem(id: 'commission', label: 'Commission', icon: HugeIcons.strokeRoundedPayment02, color: Color(0xFF26A69A)),
  CategoryItem(id: 'scholarship', label: 'Scholarship/Grants', icon: HugeIcons.strokeRoundedSchool01, color: Color(0xFFFB8C00)),
  CategoryItem(id: 'tax_refund', label: 'Tax Refund', icon: HugeIcons.strokeRoundedBook02, color: Color(0xFF3F51B5)),
  CategoryItem(id: 'pension', label: 'Pension/Allowance', icon: HugeIcons.strokeRoundedWallet01, color: Color(0xFF512DA8)),
  CategoryItem(id: 'other_income', label: 'Other Income', icon: HugeIcons.strokeRoundedMore01, color: Color(0xFF795548)),
];
