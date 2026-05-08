import 'package:flutter/material.dart';
import 'package:mexpense/expenseList/expense_db.dart';

class AddExpenseSheet extends StatefulWidget {
    const AddExpenseSheet({super.key});

    @override
    State<AddExpenseSheet> createState() => _AddExpenseSheetState();
}

class _AddExpenseSheetState extends State<AddExpenseSheet> {
    final _formKey = GlobalKey<FormState>();
    String _title = '';
    String _amount = '';
    DateTime _selectedDate = DateTime.now();
    String _selectedCategory = 'Food';
    String _notes = '';

    final List<String> _categories = [
        'Food',
        'Transport',
        'Shopping',
        'Utilities',
        'Other'
    ];

    @override
    Widget build(BuildContext context) {
        return Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                ),
            ),
            
            child: SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                        // Drag handle
                        Center(
                            child: Container(
                                width: 40,
                                height: 4,
                                margin: const EdgeInsets.only(bottom: 20),
                                decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    borderRadius: BorderRadius.circular(2),
                                ),
                            ),
                        ),
                
                        // Add Expense Title
                        const Text(
                            'Add Expense',
                            style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                            ),
                        ),
                        
                        const SizedBox(height: 24),
                
                        Form(
                            key: _formKey,
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                    // Title Label
                                    const Text(
                                        'Title',
                                        style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16,
                                        ),
                                    ),
                            
                                    const SizedBox(height: 8),
                                    
                                    // Expense Title Textfield
                                    TextFormField(
                                        decoration: InputDecoration(
                                            hintText: 'e.g. Lunch, Bus, Groceries',
                                            border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(12),
                                            ),
                                            
                                            filled: true,
                                            fillColor: Colors.grey[50],
                                        ),
                                        
                                        onChanged: (value) => _title = value,
                                        validator: (value) {
                                            if (value == null || value.isEmpty) {
                                                return 'Please enter a title';
                                            }
                                            
                                            return null;
                                        },
                                    ),
                            
                                    const SizedBox(height: 16),
                            
                                    // Amount Label
                                    const Text(
                                        'Amount',
                                        style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16,
                                        ),
                                    ),
                                    
                                    const SizedBox(height: 8),
                                    
                                    // Amount Input Textfield
                                    TextFormField(
                                        decoration: InputDecoration(
                                            prefixText: '\$ ',
                                            hintText: '0.00',
                                            border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(12),
                                            ),
                                            
                                            filled: true,
                                            fillColor: Colors.grey[50],
                                        ),
                                        
                                        keyboardType: TextInputType.number,
                                        onChanged: (value) => _amount = value,
                                        validator: (value) {
                                            if (value == null || value.isEmpty) {
                                                return 'Please enter an amount';
                                            }
                                            return null;
                                        },
                                    ),
                                
                                    const SizedBox(height: 16),
                            
                                    // Date Label
                                    const Text(
                                        'Date',
                                        style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16,
                                        ),
                                    ),
                                
                                    const SizedBox(height: 8),
                                    
                                    // Date Selector
                                    GestureDetector(
                                        onTap: () async {
                                            final DateTime? picked = await showDatePicker(
                                                context: context,
                                                initialDate: _selectedDate,
                                                firstDate: DateTime(2020),
                                                lastDate: DateTime(2030),
                                            );
                                            
                                            if (picked != null) {
                                                setState(() {
                                                    _selectedDate = picked;
                                                });
                                            }
                                        },
                                        
                                        child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                            
                                            decoration: BoxDecoration(
                                                border: Border.all(color: Colors.grey[300]!),
                                                borderRadius: BorderRadius.circular(12),
                                                color: Colors.grey[50],
                                            ),
                                            
                                            child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                    Text(
                                                        _formatDate(_selectedDate),
                                                        style: const TextStyle(fontSize: 16),
                                                    ),
                                                    Icon(Icons.calendar_today, color: Colors.grey[600]),
                                                ],
                                            ),
                                        ),
                                    ),
                            
                                    const SizedBox(height: 16),
                            
                                    // Category Label
                                    const Text(
                                        'Category',
                                        style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16,
                                        ),
                                    ),
                            
                                    const SizedBox(height: 8),
                                    
                                    // Category Type
                                    Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8),
                                        
                                        decoration: BoxDecoration(
                                            border: Border.all(color: Colors.grey[300]!),
                                            borderRadius: BorderRadius.circular(12),
                                            color: Colors.grey[50],
                                        ),
                                    
                                        child: DropdownButtonHideUnderline(
                                            child: DropdownButton<String>(
                                                value: _selectedCategory,
                                                isExpanded: true,
                                                icon: Icon(Icons.arrow_drop_down, color: Colors.grey[600]),
                                                
                                                items: _categories.map((category) {
                                                    return DropdownMenuItem(
                                                        value: category,
                                                        child: Text(category),
                                                    );
                                                }).toList(),
                                                
                                                onChanged: (value) {
                                                    setState(() {
                                                        _selectedCategory = value!;
                                                    });
                                                },
                                            ),
                                        ),
                                    ),
                            
                                    const SizedBox(height: 16),
                            
                                    // Notes Label
                                    const Text(
                                        'Notes (Optional)',
                                        style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16,
                                        ),
                                    ),
                                
                                    const SizedBox(height: 8),
                                    

                                    // Note Textfield
                                    TextFormField(
                                        decoration: InputDecoration(
                                            hintText: 'Add a note...',
                                            border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(12),
                                            ),
                                            
                                            filled: true,
                                            fillColor: Colors.grey[50],
                                        ),
                                        
                                        maxLines: 3,
                                        onChanged: (value) => _notes = value,
                                    ),
                                    
                                    const SizedBox(height: 24),
                            
                                    // Save Button
                                    SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton(
                                            onPressed: () {
                                                if (_formKey.currentState!.validate()) {
                                                    // Save expense logic here
                                                    _saveExpense();
                                                }
                                            },
                                            
                                            style: ElevatedButton.styleFrom(
                                                backgroundColor: const Color(0xFF6A5AE0),
                                                foregroundColor: Colors.white,
                                                padding: const EdgeInsets.symmetric(vertical: 16),
                                                shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(12),
                                                ),
                                            ),
                                        
                                            child: const Text(
                                                'Save Expense',
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                ),
                                            ),
                                        ),
                                    ),
                            
                                    const SizedBox(height: 20),
                                ],
                            ),
                        ),
                    ],
                ),
            ),
        );
    }
    
    String _formatDate(DateTime date) {
        return '${_getMonthName(date.month)} ${date.day}, ${date.year}';
    }
    
    String _getMonthName(int month) {
        const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
        return months[month - 1];
    }
    
    // Save method
    void _saveExpense() {
        ExpenseDB.addExpense(
            category: _selectedCategory,
            title: _title,
            amount: double.parse(_amount),
            date: _formatDate(_selectedDate),
            notes: _notes,
        );

        Navigator.pop(context);

        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text('Expense saved successfully!'),
            ),
        );
    }
}
