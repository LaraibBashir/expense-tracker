import 'package:expense_tracker/model/expense_model.dart';
import 'package:expense_tracker/utils/app_colors.dart';
import 'package:expense_tracker/utils/global.dart';
import 'package:expense_tracker/view/components/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.colorF4F6F8,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 8),
              _topBar("Categories"),
              SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 12,
                    children: [
                      _categoriesCard(),
                      _hintCard(),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12),
              CustomButton(
                buttonColor: AppColors.greenColor,
                textColor: AppColors.whiteColor,
                borderColor: AppColors.greenColor,
                buttonText: "+  Add category",
                height: 52,
                borderRadius: 16,
                fontSize: 16,
                onButtonTap: () {},
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _topBar(String title) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: AppColors.pureWhite,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.colorE3E8EE),
              ),
              child: Icon(
                Icons.chevron_left,
                size: 24,
                color: AppColors.color0F1B2D,
              ),
            ),
          ),
        ),
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            color: AppColors.color0F1B2D,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _categoriesCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.colorE3E8EE),
      ),
      child: Column(
        children: [
          for (int i = 0; i < listOfExpenses.length; i++)
            _categoryRow(listOfExpenses[i].category, showDivider: i != 0),
        ],
      ),
    );
  }

  Widget _categoryRow(
      ExpenseCategory expenseCategory, {
        bool showDivider = true,
      }) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        border: showDivider
            ? Border(top: BorderSide(color: AppColors.colorEEF1F4))
            : null,
      ),
      child: Row(
        spacing: 14,
        children: [
          Container(
            height: 34,
            width: 34,
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: expenseCategory.color,
              borderRadius: BorderRadius.circular(10),
            ),
            child: SvgPicture.asset(expenseCategory.icon),
          ),
          Expanded(
            child: Text(
              expenseCategory.name,
              style: TextStyle(
                fontSize: 15,
                color: AppColors.color0F1B2D,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Icon(Icons.drag_handle, size: 22, color: AppColors.greyColor),
        ],
      ),
    );
  }

  Widget _hintCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.colorDCF2E8,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        "Tap a category to rename it or change its color and icon. Drag the handle to reorder.",
        style: TextStyle(
          fontSize: 13,
          color: AppColors.greenColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}