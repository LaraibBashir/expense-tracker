import 'dart:convert';

import 'package:expense_tracker/model/expense_model.dart';
import 'package:get_storage/get_storage.dart';

import '../services/local_storage/local_storage_keys.dart';

List<ExpenseModel> listOfExpenses = _loadExpenses();

List<ExpenseModel> _loadExpenses() {
  final String? saved =
  GetStorage().read<String>(LocalStorageKeys.expenseListKey);

  if (saved == null) {
    return [];
  }

  return (jsonDecode(saved) as List)
      .map(
        (e) => ExpenseModel.fromJson(
      Map<String, dynamic>.from(e as Map),
    ),
  )
      .toList();
}

Future<void> saveExpense() {
  return GetStorage().write(
    LocalStorageKeys.expenseListKey,
    jsonEncode(
      listOfExpenses.map((e) => e.toJson()).toList(),
    ),
  );
}