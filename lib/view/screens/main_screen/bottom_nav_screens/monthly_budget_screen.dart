import 'package:expense_tracker/utils/app_colors.dart';
import 'package:expense_tracker/view/components/custom_button.dart';
import 'package:flutter/material.dart';

class MonthlyBudgetScreen extends StatefulWidget {
  const MonthlyBudgetScreen({super.key});

  @override
  State<MonthlyBudgetScreen> createState() => _MonthlyBudgetScreenState();
}

class _MonthlyBudgetScreenState extends State<MonthlyBudgetScreen> {
  bool _isWarnOn = true;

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
              _topBar("Monthly budget"),
              SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 12,
                    children: [
                      _budgetCard(),
                      _warnCard(),
                      Text(
                        "Limits by category",
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.greyColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      _limitsCard(),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12),
              CustomButton(
                buttonColor: AppColors.greenColor,
                textColor: AppColors.whiteColor,
                borderColor: AppColors.greenColor,
                buttonText: "Save budget",
                height: 52,
                borderRadius: 16,
                fontSize: 16,
                onButtonTap: () => Navigator.pop(context),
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

  Widget _budgetCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.greenColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Text(
            "Total budget for October",
            style: TextStyle(
              fontSize: 13,
              color: AppColors.whiteColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            "Rs 60,000",
            style: TextStyle(
              fontSize: 38,
              letterSpacing: -0.5,
              color: AppColors.whiteColor,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            "Rs 51,000 given to categories · Rs 9,000 not assigned",
            style: TextStyle(
              fontSize: 12,
              color: AppColors.whiteColor,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _warnCard() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.colorE3E8EE),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Warn me at 80%",
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.color0F1B2D,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                "Get a nudge before you overspend",
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.greyColor,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          _toggle(_isWarnOn, () {
            setState(() => _isWarnOn = !_isWarnOn);
          }),
        ],
      ),
    );
  }

  Widget _limitsCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.colorE3E8EE),
      ),
      child: Column(
        children: [
          _limitRow("Food", "Rs 11,600 / 15,000", 0.77, AppColors.greenColor),
          _limitRow(
            "Bills",
            "Rs 12,800 / 14,000",
            0.91,
            AppColors.redColor,
            isOver: true,
          ),
          _limitRow(
            "Transport",
            "Rs 5,200 / 6,000",
            0.87,
            Color(0xFFC2410C),
          ),
          _limitRow(
            "Shopping",
            "Rs 4,800 / 8,000",
            0.6,
            AppColors.greenColor,
          ),
          _limitRow("Health", "Rs 2,400 / 4,000", 0.6, AppColors.greenColor),
          _limitRow("Fun", "Rs 3,200 / 4,000", 0.8, Color(0xFFC2410C)),
        ],
      ),
    );
  }

  Widget _limitRow(
      String name,
      String amount,
      double progress,
      Color color, {
        bool isOver = false,
      }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Column(
        spacing: 6,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.color0F1B2D,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                amount,
                style: TextStyle(
                  fontSize: 13,
                  color: isOver ? AppColors.redColor : AppColors.greyColor,
                  fontWeight: isOver ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              minHeight: 6,
              value: progress,
              color: color,
              backgroundColor: AppColors.colorEEF1F4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _toggle(bool isOn, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        height: 28,
        width: 46,
        padding: EdgeInsets.all(3),
        alignment: isOn ? Alignment.centerRight : Alignment.centerLeft,
        decoration: BoxDecoration(
          color: isOn ? AppColors.greenColor : AppColors.color9AA5B5,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Container(
          height: 22,
          width: 22,
          decoration: BoxDecoration(
            color: AppColors.pureWhite,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}