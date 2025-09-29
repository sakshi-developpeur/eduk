import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_text_field.dart';
import 'package:venture_edu_pro/app_manager/common/custom_dropdown.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/controllers/vendor_controller.dart';
import 'package:venture_edu_pro/data_modal/vendor_models.dart';

class VendorSearchFilter extends StatelessWidget {
  const VendorSearchFilter({super.key, required this.controller});

  final VendorController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppPaddings.symmetric(h: 16, v: 8),
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Search field
          MyTextField(
            controller: TextEditingController(),
            labelText: 'Search Vendors',
            hintText: 'Search by name, company, category, or email',
            prefixIcon: Icon(Icons.search),
            onChanged: (value) => controller.searchVendors(value ?? ''),
          ),

          Spacing.h(16),

          // Filter and sort row
          Row(
            children: [
              // Category filter
              Expanded(
                child: Obx(
                  () => CustomDropdown<String>(
                    label: 'by Category',
                    value: controller.selectedCategory.value.isNotEmpty
                        ? controller.selectedCategory.value
                        : null,
                    items: [
                      const DropdownMenuItem(
                        value: '',
                        child: Text('All Categories'),
                      ),
                      ...VendorCategory.categories.map(
                        (category) => DropdownMenuItem(
                          value: category,
                          child: Text(category),
                        ),
                      ),
                    ],
                    onChanged: (value) =>
                        controller.filterByCategory(value ?? ''),
                  ),
                ),
              ),

              Spacing.w(12),

              // Sort dropdown
              Expanded(
                child: Obx(
                  () => CustomDropdown<String>(
                    label: 'Sort by',
                    value: controller.sortBy.value,
                    items: const [
                      DropdownMenuItem(value: 'name', child: Text('Name')),
                      DropdownMenuItem(
                        value: 'category',
                        child: Text('Category'),
                      ),
                      DropdownMenuItem(
                        value: 'company',
                        child: Text('Company'),
                      ),
                      DropdownMenuItem(
                        value: 'contract_start',
                        child: Text('Contract Start'),
                      ),
                      DropdownMenuItem(
                        value: 'contract_end',
                        child: Text('Contract End'),
                      ),
                    ],
                    onChanged: (value) =>
                        controller.sortVendors(value ?? 'name'),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
