import 'package:get/get.dart';
import '../../../../core/base/baseController.dart';
import '../../../../data_modal/expense_models.dart';
import '../../../../app_manager/common/image_picker.dart';
import '../services/expense_service.dart';

class ExpenseController extends BaseController {
  final ExpenseService _expenseService = ExpenseService();

  // Observable variables
  final RxList<ExpenseModel> expenses = <ExpenseModel>[].obs;
  final RxList<ExpenseModel> filteredExpenses = <ExpenseModel>[].obs;

  // Search and filter
  final RxString searchQuery = ''.obs;
  final RxString selectedCategory = 'All'.obs;
  final RxString selectedSortBy = 'Date'.obs;

  // Loading states
  final RxBool isLoadingExpenses = false.obs;
  final RxBool isAddingExpense = false.obs;
  final RxBool isUpdatingExpense = false.obs;
  final RxBool isDeletingExpense = false.obs;

  // Summary data
  final RxMap<String, dynamic> summaryData = <String, dynamic>{}.obs;

  // Form data
  final Rx<ExpenseFormData> formData = ExpenseFormData().obs;
  final RxBool isFormValid = false.obs;

  // Filter options
  final List<String> sortOptions = ['Date', 'Amount', 'Name', 'Category'];

  @override
  void onInit() {
    super.onInit();
    _loadExpenses();
  }

  /// Load all expenses
  Future<void> _loadExpenses() async {
    try {
      isLoadingExpenses.value = true;
      final expensesList = await _expenseService.getAllExpenses();
      expenses.assignAll(expensesList);
      filteredExpenses.assignAll(expensesList);
      await _loadSummaryData();
    } catch (e) {
      print('Error loading expenses: $e');
    } finally {
      isLoadingExpenses.value = false;
    }
  }

  /// Load summary data
  Future<void> _loadSummaryData() async {
    try {
      final summary = await _expenseService.getExpenseSummary();
      summaryData.assignAll(summary);
    } catch (e) {
      print('Error loading summary data: $e');
    }
  }

  /// Search expenses
  void searchExpenses(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  /// Filter by category
  void filterByCategory(String category) {
    selectedCategory.value = category;
    _applyFilters();
  }

  /// Sort expenses
  void sortExpenses(String sortBy) {
    selectedSortBy.value = sortBy;
    _applyFilters();
  }

  /// Apply search, filter, and sort
  void _applyFilters() {
    List<ExpenseModel> filtered = List.from(expenses);

    // Apply search filter
    if (searchQuery.value.isNotEmpty) {
      final query = searchQuery.value.toLowerCase();
      filtered = filtered.where((expense) {
        return expense.expenseName.toLowerCase().contains(query) ||
            expense.expenseCategory.toLowerCase().contains(query) ||
            expense.description.toLowerCase().contains(query);
      }).toList();
    }

    // Apply category filter
    if (selectedCategory.value != 'All') {
      filtered = filtered
          .where((expense) => expense.expenseCategory == selectedCategory.value)
          .toList();
    }

    // Apply sorting
    switch (selectedSortBy.value) {
      case 'Date':
        filtered.sort((a, b) => b.expenseDate.compareTo(a.expenseDate));
        break;
      case 'Amount':
        filtered.sort((a, b) => b.amount.compareTo(a.amount));
        break;
      case 'Name':
        filtered.sort((a, b) => a.expenseName.compareTo(b.expenseName));
        break;
      case 'Category':
        filtered.sort((a, b) => a.expenseCategory.compareTo(b.expenseCategory));
        break;
    }

    filteredExpenses.assignAll(filtered);
  }

  /// Clear all filters
  void clearFilters() {
    searchQuery.value = '';
    selectedCategory.value = 'All';
    selectedSortBy.value = 'Date';
    filteredExpenses.assignAll(expenses);
  }

  /// Add new expense
  Future<void> addExpense() async {
    if (!formData.value.isValid) {
      showErrorMessage(message: 'Please fill all required fields');
      return;
    }

    try {
      isAddingExpense.value = true;
      final result = await _expenseService.addExpense(formData.value);

      if (result['success']) {
        showSuccessMessage(message: result['message']);
        formData.value.clear();
        _validateForm();
        await _loadExpenses();
      } else {
        showErrorMessage(message: result['message']);
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to add expense: $e');
    } finally {
      isAddingExpense.value = false;
    }
  }

  /// Update expense
  Future<void> updateExpense(int addExpenseId) async {
    if (!formData.value.isValid) {
      showErrorMessage(message: 'Please fill all required fields');
      return;
    }

    try {
      isUpdatingExpense.value = true;
      final result = await _expenseService.updateExpense(
        formData.value,
        addExpenseId,
      );

      if (result['success']) {
        showSuccessMessage(message: result['message']);
        formData.value.clear();
        _validateForm();
        await _loadExpenses();
      } else {
        showErrorMessage(message: result['message']);
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to update expense: $e');
    } finally {
      isUpdatingExpense.value = false;
    }
  }

  /// Delete expense
  Future<void> deleteExpense(int addExpenseId) async {
    try {
      isDeletingExpense.value = true;
      final result = await _expenseService.deleteExpense(addExpenseId);

      if (result['success']) {
        showSuccessMessage(message: result['message']);
        await _loadExpenses();
      } else {
        showErrorMessage(message: result['message']);
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to delete expense: $e');
    } finally {
      isDeletingExpense.value = false;
    }
  }

  /// Set form data for editing
  void setFormDataForEdit(ExpenseModel expense) {
    formData.value = ExpenseFormData(
      expenseName: expense.expenseName,
      expenseCategory: expense.expenseCategory,
      expenseDate: expense.expenseDate,
      amount: expense.amount,
      description: expense.description,
      expenseReceipt: expense.expenseReceipt,
    );
    formData.refresh();
    _validateForm();
  }

  /// Update form field
  void updateFormField(String field, dynamic value) {
    switch (field) {
      case 'expenseName':
        formData.value.expenseName = value;
        break;
      case 'expenseCategory':
        formData.value.expenseCategory = value;
        break;
      case 'expenseDate':
        formData.value.expenseDate = value;
        break;
      case 'amount':
        formData.value.amount = value;
        break;
      case 'description':
        formData.value.description = value;
        break;
      case 'expenseReceipt':
        formData.value.expenseReceipt = value;
        break;
      case 'receiptFile':
        formData.value.receiptFile = value;
        break;
    }
    formData.refresh();
    _validateForm();
  }

  /// Validate form
  void validateForm() {
    isFormValid.value = formData.value.isValid;
  }

  /// Validate form (private method for internal use)
  void _validateForm() {
    isFormValid.value = formData.value.isValid;
  }

  /// Refresh data
  Future<void> refreshData() async {
    await _loadExpenses();
  }

  /// Get available categories
  List<String> get availableCategories {
    final categories = expenses.map((e) => e.expenseCategory).toSet().toList();
    categories.sort();
    return ['All', ...categories];
  }

  /// Get total expenses count
  int get totalExpensesCount => expenses.length;

  /// Get filtered expenses count
  int get filteredExpensesCount => filteredExpenses.length;

  /// Get summary statistics
  int get totalExpenses => summaryData['totalExpenses'] ?? 0;
  double get totalAmount => (summaryData['totalAmount'] ?? 0.0).toDouble();
  double get averageAmount => (summaryData['averageAmount'] ?? 0.0).toDouble();
  String get topCategory => summaryData['topCategory'] ?? 'None';
  double get topCategoryAmount =>
      (summaryData['topCategoryAmount'] ?? 0.0).toDouble();

  /// Pick receipt file
  Future<void> pickReceiptFile() async {
    try {
      final file = await ImagePickerHelper.pickImage(Get.context!);
      if (file != null) {
        updateFormField('receiptFile', file);
        updateFormField('expenseReceipt', file.path);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to pick file: $e');
    }
  }

  /// Remove receipt file
  void removeReceiptFile() {
    updateFormField('receiptFile', null);
    updateFormField('expenseReceipt', null);
  }
}
