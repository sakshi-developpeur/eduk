import 'dart:io';

class ExpenseModel {
  final int addExpenseId;
  final String expenseName;
  final String expenseCategory;
  final String expenseDate;
  final int amount;
  final String description;
  final String? expenseReceipt;

  ExpenseModel({
    required this.addExpenseId,
    required this.expenseName,
    required this.expenseCategory,
    required this.expenseDate,
    required this.amount,
    required this.description,
    this.expenseReceipt,
  });

  factory ExpenseModel.fromJson(Map<String, dynamic> json) {
    return ExpenseModel(
      addExpenseId: json['addExpenseId'] ?? 0,
      expenseName: json['expenseName'] ?? '',
      expenseCategory: json['expenseCategory'] ?? '',
      expenseDate: json['expenseDate'] ?? '',
      amount: (json['amount'] ?? 0).toInt(),
      description: json['description'] ?? '',
      expenseReceipt: json['expenseReceipt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'addExpenseId': addExpenseId,
      'expenseName': expenseName,
      'expenseCategory': expenseCategory,
      'expenseDate': expenseDate,
      'amount': amount,
      'description': description,
      'expenseReceipt': expenseReceipt,
    };
  }

  // Computed properties
  String get formattedAmount => '₹${amount.toStringAsFixed(0)}';
  String get formattedDate {
    if (expenseDate.isEmpty) return 'N/A';
    try {
      final date = DateTime.parse(expenseDate);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return expenseDate;
    }
  }

  String get categoryDisplay =>
      expenseCategory.isEmpty ? 'Uncategorized' : expenseCategory;
  String get nameDisplay =>
      expenseName.isEmpty ? 'Unnamed Expense' : expenseName;
  String get descriptionDisplay =>
      description.isEmpty ? 'No description' : description;
  bool get hasReceipt => expenseReceipt != null && expenseReceipt!.isNotEmpty;
}

class ExpenseResponse {
  final List<ExpenseModel> expenses;
  final String message;
  final int status;

  ExpenseResponse({
    required this.expenses,
    required this.message,
    required this.status,
  });

  factory ExpenseResponse.fromJson(Map<String, dynamic> json) {
    return ExpenseResponse(
      expenses:
          (json['data'] as List<dynamic>?)
              ?.map((item) => ExpenseModel.fromJson(item))
              .toList() ??
          [],
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
    );
  }
}

class ExpenseFormData {
  String expenseName;
  String expenseCategory;
  String expenseDate;
  int amount;
  String description;
  String? expenseReceipt;
  File? receiptFile;

  ExpenseFormData({
    this.expenseName = '',
    this.expenseCategory = '',
    this.expenseDate = '',
    this.amount = 0,
    this.description = '',
    this.expenseReceipt,
    this.receiptFile,
  });

  Map<String, String> toJson() {
    return {
      'expenseName': expenseName,
      'expenseCategory': expenseCategory,
      'expenseDate': expenseDate,
      'amount': amount.toString(),
      'description': description,
      'expenseReceipt': expenseReceipt ?? '',
    };
  }

  Map<String, String> toUpdateJson(int addExpenseId) {
    return {
      'addExpenseId': addExpenseId.toString(),
      'expenseName': expenseName,
      'expenseCategory': expenseCategory,
      'expenseDate': expenseDate,
      'amount': amount.toString(),
      'description': description,
      'expenseReceipt': expenseReceipt ?? '',
    };
  }

  bool get isValid {
    return expenseName.isNotEmpty &&
        expenseCategory.isNotEmpty &&
        expenseDate.isNotEmpty &&
        amount > 0;
  }

  void clear() {
    expenseName = '';
    expenseCategory = '';
    expenseDate = '';
    amount = 0;
    description = '';
    expenseReceipt = null;
    receiptFile = null;
  }
}

// Expense categories
class ExpenseCategory {
  static const List<String> categories = [
    'Transport',
    'Meals',
    'Books',
    'Activities',
    'Sports',
    'Events',
    'Professional Development',
    'Teaching Materials',
    'Equipment',
    'Services',
    'Office Supplies',
    'Maintenance',
    'Utilities',
    "Insurance",
    "Training",
    "Conference",
    "Workshop",
    "Software License",
    'Hardware',
    'Furniture',
    'Other',
  ];
}
