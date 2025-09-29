import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/base/baseController.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/loading_widget.dart';
import '../../../../app_manager/no_data_found_widget.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../controllers/expense_controller.dart';
import '../widgets/expense_header.dart';
import '../widgets/expense_search_filter.dart';
import '../widgets/expense_list.dart';
import '../widgets/expense_form_bottom_sheet.dart';

class ExpenseView extends BasePage<ExpenseController> {
  const ExpenseView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        title: Text(
          'Expenses',
          style: MyTextTheme.largeBCB.copyWith(
            color: AppColor.surfaceColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppColor.primaryColor,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColor.surfaceColor),
        actions: [
          IconButton(
            onPressed: controller.refreshData,
            icon: Icon(Icons.refresh, color: AppColor.surfaceColor),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoadingExpenses.value) {
          return const Center(child: LoadingWidget());
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              // Header with summary
              ExpenseHeader(controller: controller),

              // Search and Filter
              ExpenseSearchFilter(controller: controller),

              // Expense List
              Obx(() {
                if (controller.filteredExpenses.isEmpty) {
                  return Container(
                    height: Get.height * 0.4,
                    child: const NoDataFoundWidget(),
                  );
                }

                return ExpenseList(controller: controller);
              }),
            ],
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddExpenseForm(),
        backgroundColor: AppColor.primaryColor,
        child: Icon(Icons.add, color: AppColor.surfaceColor),
      ),
    );
  }

  void _showAddExpenseForm() {
    controller.formData.value.clear();
    controller.formData.refresh();
    controller.updateFormField('expenseName', '');
    Get.bottomSheet(
      ExpenseFormBottomSheet(controller: controller),
      isScrollControlled: true,
    );
  }
}
