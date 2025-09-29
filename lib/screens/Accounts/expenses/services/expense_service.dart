import 'dart:io';
import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../data_modal/expense_models.dart';

class ExpenseService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get all expenses
  Future<List<ExpenseModel>> getAllExpenses() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getAllExpenses);

      if (response.statusCode == 200 && response.body != null) {
        final List<dynamic> expensesData = response.body['data'] ?? [];
        return expensesData.map((item) => ExpenseModel.fromJson(item)).toList();
      }
      return [];
    } catch (e) {
      print('Error getting expenses: $e');
      return [];
    }
  }

  /// Add new expense
  Future<Map<String, dynamic>> addExpense(ExpenseFormData formData) async {
    try {
      // Prepare files for upload
      Map<String, File>? files;
      if (formData.receiptFile != null) {
        files = {'expenseReceipt': formData.receiptFile!};
      }

      final response = await _apiRepository.multiPartApiCall(
        EndPoints.addExpense,
        formData.toJson(),
        files,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseBody = response.body;
        return {
          'success': true,
          'message': 'Expense added successfully',
          'data': responseBody,
        };
      }
      return {
        'success': false,
        'message': 'Failed to add expense',
        'data': null,
      };
    } catch (e) {
      print('Error adding expense: $e');
      return {'success': false, 'message': 'Error: $e', 'data': null};
    }
  }

  /// Update expense
  Future<Map<String, dynamic>> updateExpense(
    ExpenseFormData formData,
    int addExpenseId,
  ) async {
    try {
      // Prepare files for upload
      Map<String, File>? files;
      if (formData.receiptFile != null) {
        files = {'expenseReceipt': formData.receiptFile!};
      }

      final response = await _apiRepository.putMultipartApi(
        EndPoints.updateExpense,
        formData.toUpdateJson(addExpenseId),
        files,
      );

      if (response.statusCode == 200) {
        final responseBody = response.body;
        return {
          'success': true,
          'message': 'Expense updated successfully',
          'data': responseBody,
        };
      }
      return {
        'success': false,
        'message': 'Failed to update expense',
        'data': null,
      };
    } catch (e) {
      print('Error updating expense: $e');
      return {'success': false, 'message': 'Error: $e', 'data': null};
    }
  }

  /// Delete expense
  Future<Map<String, dynamic>> deleteExpense(int addExpenseId) async {
    try {
      var queryParams = {'addExpenseId': addExpenseId.toString()};
      final response = await _apiRepository.deleteReq(
        EndPoints.deleteExpense,
        query: queryParams,
      );

      if (response.statusCode == 200 && response.body != null) {
        return {
          'success': true,
          'message': 'Expense deleted successfully',
          'data': response.body,
        };
      }
      return {
        'success': false,
        'message': 'Failed to delete expense',
        'data': null,
      };
    } catch (e) {
      print('Error deleting expense: $e');
      return {'success': false, 'message': 'Error: $e', 'data': null};
    }
  }

  /// Get expense summary
  Future<Map<String, dynamic>> getExpenseSummary() async {
    try {
      final expenses = await getAllExpenses();

      int totalAmount = 0;
      Map<String, int> categoryTotals = {};
      Map<String, int> categoryCounts = {};

      for (final expense in expenses) {
        totalAmount += expense.amount;

        // Category totals
        if (categoryTotals.containsKey(expense.expenseCategory)) {
          categoryTotals[expense.expenseCategory] =
              categoryTotals[expense.expenseCategory]! + expense.amount;
          categoryCounts[expense.expenseCategory] =
              categoryCounts[expense.expenseCategory]! + 1;
        } else {
          categoryTotals[expense.expenseCategory] = expense.amount;
          categoryCounts[expense.expenseCategory] = 1;
        }
      }

      // Find top category
      String topCategory = 'None';
      int topCategoryAmount = 0;
      categoryTotals.forEach((category, amount) {
        if (amount > topCategoryAmount) {
          topCategoryAmount = amount;
          topCategory = category;
        }
      });

      return {
        'totalExpenses': expenses.length,
        'totalAmount': totalAmount,
        'averageAmount': expenses.isNotEmpty
            ? totalAmount / expenses.length
            : 0.0,
        'topCategory': topCategory,
        'topCategoryAmount': topCategoryAmount,
        'categoryTotals': categoryTotals,
        'categoryCounts': categoryCounts,
      };
    } catch (e) {
      print('Error getting expense summary: $e');
      return {
        'totalExpenses': 0,
        'totalAmount': 0.0,
        'averageAmount': 0.0,
        'topCategory': 'None',
        'topCategoryAmount': 0.0,
        'categoryTotals': <String, double>{},
        'categoryCounts': <String, int>{},
      };
    }
  }
}
