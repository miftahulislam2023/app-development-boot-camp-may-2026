import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:mexpense/core/theme/app_colors.dart';
import 'package:mexpense/core/theme/app_radius.dart';
import 'package:mexpense/core/theme/app_text_styles.dart';
import 'package:mexpense/core/constants/categories.dart';

import '../../domain/entities/transaction.dart';
import '../providers/transaction_provider.dart';

class AddTransactionScreen extends ConsumerStatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  ConsumerState<AddTransactionScreen> createState() =>
      _AddTransactionScreenState();
}

class _AddTransactionScreenState extends ConsumerState<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();

  String _type = 'expense';
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  String _category = expenseCategories.first.label;

  List<CategoryItem> get _expenseCategories => expenseCategories;
  List<CategoryItem> get _incomeCategories => incomeCategories;
  List<CategoryItem> get categories => _type == 'expense' ? _expenseCategories : _incomeCategories;

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(transactionProvider.notifier);

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.background,
          leading: IconButton(
            icon: const HugeIcon(
              icon: HugeIcons.strokeRoundedArrowLeft01,
              color: AppColors.onBackground,
              size: 32,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            "Add Transaction",
            style: AppTextStyles.displayMedium.copyWith(
              color: AppColors.onBackground,
            ),
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: MediaQuery.viewInsetsOf(context).bottom > 0 ? 8 : 16,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8EFF1),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Row(
                              children: [
                                Expanded(child: _buildToggle("expense")),
                                Expanded(child: _buildToggle("income")),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          // amount Card
                          _buildCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Amount"),
                                const SizedBox(height: 8),
                                TextFormField(
                                  controller: _amountController,
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  decoration: const InputDecoration(
                                    prefixText: "৳ ",
                                    border: InputBorder.none,
                                    hintText: "0.00",
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Enter amount";
                                    }
                                    if (double.tryParse(value) == null) {
                                      return "Invalid number";
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          // category Card
                          _buildCard(
                            child: DropdownButtonFormField<String>(
                              value: _category,
                              decoration: const InputDecoration(
                                labelText: "Category",
                                border: InputBorder.none,
                              ),
                              items: categories
                                  .map(
                                    (c) => DropdownMenuItem(
                                      value: c.label,
                                      child: Row(
                                        children: [
                                          HugeIcon(icon: c.icon, size: 18, color: AppColors.onBackground),
                                          const SizedBox(width: 8),
                                          Text(c.label),
                                        ],
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) {
                                setState(() => _category = value!);
                              },
                            ),
                          ),

                          const SizedBox(height: 16),

                          // date Card
                          _buildCard(
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: const Text("Date"),
                              subtitle: Text(
                                "${_selectedDate.toLocal()}".split(' ')[0],
                              ),
                              trailing: const Icon(Icons.calendar_today),
                              onTap: () async {
                                final picked = await showDatePicker(
                                  context: context,
                                  initialDate: _selectedDate,
                                  firstDate: DateTime(2020),
                                  lastDate: DateTime.now(),
                                );

                                if (picked != null) {
                                  setState(() => _selectedDate = picked);
                                }
                              },
                            ),
                          ),

                          const SizedBox(height: 16),

                          // note Card
                          _buildCard(
                            child: TextFormField(
                              controller: _noteController,
                              maxLines: 3,
                              decoration: const InputDecoration(
                                hintText: "Add note...",
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),

                  // save Button
                  SizedBox(
                    height: 64,
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryContainer,
                        shape: RoundedRectangleBorder(
                          borderRadius: AppRadius.lg,
                        ),
                      ),
                      onPressed: () async {
                        if (!_formKey.currentState!.validate()) return;

                        final tx = Transaction(
                          id: DateTime.now().toString(),
                          type: _type,
                          amount: double.parse(_amountController.text),
                          category: _category,
                          date: _selectedDate,
                          note: _noteController.text.isEmpty
                              ? null
                              : _noteController.text,
                        );

                        await notifier.add(tx);

                        if (context.mounted) {
                          Navigator.pop(context);
                        }
                      },
                      child: Text(
                        "Save",
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: AppColors.onPrimary,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // toggle
  Widget _buildToggle(String value) {
    final isSelected = _type == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          _type = value;
          _category = categories.first.label;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Center(
          child: Text(
            value.toUpperCase(),
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: isSelected
                  ? (value == 'expense'
                        ? const Color(0xFFB4271D)
                        : const Color(0xFF2ECC71))
                  : const Color(0xFF3D4A3E),
            ),
          ),
        ),
      ),
    );
  }

  // cards
  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}
