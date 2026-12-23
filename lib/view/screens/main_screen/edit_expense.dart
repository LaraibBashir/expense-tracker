import 'package:expense_tracker/model/expense_model.dart';
import 'package:expense_tracker/utils/app_colors.dart';
import 'package:expense_tracker/utils/global.dart';
import 'package:expense_tracker/view/components/custom_button.dart';
import 'package:expense_tracker/view/components/custom_text_field.dart';
import 'package:flutter/material.dart';

class EditExpense extends StatefulWidget {
  final ExpenseModel expenseModel;

  const EditExpense({super.key, required this.expenseModel});

  @override
  State<EditExpense> createState() => _EditExpenseSheetState();
}

class _EditExpenseSheetState extends State<EditExpense> {
  late final TextEditingController _nameController;
  late final TextEditingController _amountController;
  late final TextEditingController _paidWithController;
  late final TextEditingController _noteController;
  late ExpenseCategory _selectedCategory;

  final List<ExpenseCategory> _categories = <ExpenseCategory>[];

  @override
  void initState() {
    super.initState();
    final ExpenseModel expense = widget.expenseModel;
    _nameController = TextEditingController(text: expense.name);
    _amountController = TextEditingController(
      text: expense.expValue.toStringAsFixed(0),
    );
    _paidWithController = TextEditingController(text: expense.paidWith);
    _noteController = TextEditingController(text: expense.note);
    _selectedCategory = expense.category;

    for (final ExpenseModel item in listOfExpenses) {
      final bool isAdded = _categories.any(
            (category) => category.name == item.category.name,
      );
      if (!isAdded) _categories.add(item.category);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _paidWithController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _save() {
    final double? amount = double.tryParse(
      _amountController.text.trim().replaceAll(',', ''),
    );
    if (_nameController.text.trim().isEmpty || amount == null) return;

    final ExpenseModel updatedExpense = ExpenseModel(
      expenseID: widget.expenseModel.expenseID,
      name: _nameController.text.trim(),
      category: _selectedCategory,
      createdAt: widget.expenseModel.createdAt,
      expValue: amount,
      paidWith: _paidWithController.text.trim().isEmpty
          ? "Cash"
          : _paidWithController.text.trim(),
      note: _noteController.text.trim(),
    );
    Navigator.pop(context, updatedExpense);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      // This keeps the sheet above the keyboard
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  height: 4,
                  width: 40,
                  decoration: BoxDecoration(
                    color: AppColors.colorE3E8EE,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              SizedBox(height: 16),
              Text(
                "Edit expense",
                style: TextStyle(
                  fontSize: 20,
                  color: AppColors.color0F1B2D,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 16),
              _label("Name"),
              CustomTextField(
                hintText: "Expense name",
                textFieldController: _nameController,
              ),
              SizedBox(height: 12),
              _label("Amount"),
              CustomTextField(
                hintText: "0",
                isNumberInput: true,
                textFieldController: _amountController,
              ),
              SizedBox(height: 12),
              _label("Category"),
              // These are the categories to choose from
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final ExpenseCategory category in _categories)
                    _categoryChip(category),
                ],
              ),
              SizedBox(height: 12),
              _label("Paid with"),
              CustomTextField(
                hintText: "Cash",
                textFieldController: _paidWithController,
              ),
              SizedBox(height: 12),
              _label("Note"),
              CustomTextField(
                hintText: "Add a note",
                textFieldController: _noteController,
              ),
              SizedBox(height: 20),
              CustomButton(
                buttonColor: AppColors.greenColor,
                buttonText: "Save changes",
                textColor: AppColors.pureWhite,
                borderColor: AppColors.greenColor,
                height: 52,
                borderRadius: 16,
                fontSize: 16,
                onButtonTap: _save,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          color: AppColors.greyColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _categoryChip(ExpenseCategory category) {
    final bool isSelected = category.name == _selectedCategory.name;
    return GestureDetector(
      onTap: () => setState(() => _selectedCategory = category),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: category.color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.greenColor : Colors.transparent,
            width: 2,
          ),
        ),
        child: Text(
          category.name,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.color0F1B2D,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}