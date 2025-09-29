import 'package:flutter/material.dart';
import 'package:venture_edu_pro/app_manager/common/custom_dropdown.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/my_text_field.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/data_modal/vendor_models.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/add_vendor/controllers/add_vendor_controller.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/add_vendor/widgets/bus_management_section.dart';

class VendorForm extends StatelessWidget {
  final AddVendorController controller;

  const VendorForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Basic Information Section
        _buildSectionHeader('Basic Information', Icons.person),
        Spacing.h(16),

        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.nameController,
                labelText: 'Vendor Name *',
                hintText: 'Enter vendor name',
              ),
            ),
            Spacing.w(12),
            Expanded(
              child: MyTextField(
                controller: controller.companyNameController,
                labelText: 'Company Name',
                hintText: 'Enter company name',
                maxLine: 1,
              ),
            ),
          ],
        ),

        Spacing.h(16),

        Row(
          children: [
            Expanded(
              child: Builder(
                builder: (context) {
                  // Create items list once to avoid duplicates
                  final categoryItems = VendorCategory.categories
                      .map(
                        (category) => DropdownMenuItem<String>(
                          value: category,
                          child: Text(category),
                        ),
                      )
                      .toList();

                  // Debug logging
                  print('Category items count: ${categoryItems.length}');
                  print(
                    'Category values: ${categoryItems.map((item) => item.value).toList()}',
                  );

                  // Check if the current value exists in the items
                  final currentValue = controller.formData.value.category;
                  final validValue =
                      currentValue.isNotEmpty &&
                          categoryItems.any(
                            (item) => item.value == currentValue,
                          )
                      ? currentValue
                      : null;

                  // Debug logging for edit scenario
                  print('Current category value: "$currentValue"');
                  print('Valid value: "$validValue"');
                  print(
                    'Is current value in items: ${categoryItems.any((item) => item.value == currentValue)}',
                  );

                  return CustomDropdown<String>(
                    label: 'Category *',
                    value: validValue,
                    items: categoryItems,
                    onChanged: (value) =>
                        controller.updateFormField('category', value ?? ''),
                  );
                },
              ),
            ),
            Spacing.w(12),
            Expanded(
              child: MyTextField(
                controller: controller.contactPersonController,
                labelText: 'Contact Person *',
                hintText: 'Enter contact person name',
                maxLine: 1,
              ),
            ),
          ],
        ),

        Spacing.h(20),

        // Contact Information Section
        _buildSectionHeader('Contact Information', Icons.contact_phone),
        Spacing.h(16),

        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.phoneController,
                labelText: 'Phone Number *',
                hintText: 'Enter phone number',
                keyboardType: TextInputType.phone,
                maxLine: 1,
              ),
            ),
            Spacing.w(12),
            Expanded(
              child: MyTextField(
                controller: controller.emailController,
                labelText: 'Email Address *',
                hintText: 'Enter email address',
                keyboardType: TextInputType.emailAddress,
              ),
            ),
          ],
        ),

        Spacing.h(16),

        MyTextField(
          controller: controller.addressController,
          labelText: 'Address *',
          hintText: 'Enter complete address',
          maxLine: 3,
        ),

        Spacing.h(20),

        // Personal Information Section
        _buildSectionHeader('Personal Information', Icons.info),
        Spacing.h(16),

        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.ageController,
                labelText: 'Age',
                hintText: 'Enter age',
                keyboardType: TextInputType.number,
              ),
            ),
            Spacing.w(12),
            Expanded(
              child: MyTextField(
                controller: controller.aadharNumberController,
                labelText: 'Aadhar Number',
                hintText: 'Enter Aadhar number',
                keyboardType: TextInputType.number,
                maxLine: 1,
              ),
            ),
          ],
        ),

        Spacing.h(16),

        MyTextField(
          controller: controller.panNumberController,
          labelText: 'PAN Number',
          hintText: 'Enter PAN number',
        ),

        Spacing.h(20),

        // Banking Information Section
        _buildSectionHeader('Banking Information', Icons.account_balance),
        Spacing.h(16),

        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.bankNameController,
                labelText: 'Bank Name',
                hintText: 'Enter bank name',
              ),
            ),
            Spacing.w(12),
            Expanded(
              child: MyTextField(
                controller: controller.ifscCodeController,
                labelText: 'IFSC Code',
                hintText: 'Enter IFSC code',
              ),
            ),
          ],
        ),

        Spacing.h(16),

        MyTextField(
          controller: controller.accountNumberController,
          labelText: 'Account Number',
          hintText: 'Enter account number',
          keyboardType: TextInputType.number,
        ),

        Spacing.h(20),

        // Business Information Section
        _buildSectionHeader('Business Information', Icons.business),
        Spacing.h(16),

        MyTextField(
          controller: controller.udyamNumberController,
          labelText: 'Udyam Number',
          hintText: 'Enter Udyam registration number',
        ),

        Spacing.h(16),

        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.contractStartdateController,
                labelText: 'Contract Start Date',
                hintText: 'YYYY-MM-DD',
                readOnly: true,
                onTap: () => _selectDate(context, 'contractStartdate'),
              ),
            ),
            Spacing.w(12),
            Expanded(
              child: MyTextField(
                controller: controller.contractEndDateController,
                labelText: 'Contract End Date',
                hintText: 'YYYY-MM-DD',
                readOnly: true,
                onTap: () => _selectDate(context, 'contractEndDate'),
              ),
            ),
          ],
        ),

        Spacing.h(20),

        // Bus Management Section
        BusManagementSection(controller: controller),

        Spacing.h(20),

        // Login Information Section
        _buildSectionHeader('Login Information', Icons.lock),
        Spacing.h(16),

        MyTextField(
          controller: controller.passwordController,
          labelText: 'Password',
          hintText: 'Enter password for vendor login',
          isPasswordField: true,
        ),

        Spacing.h(100), // Extra space for bottom sheet
      ],
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.blue, size: 20),
        Spacing.w(8),
        Text(title, style: MyTextTheme.bold(16, Colors.black87)),
      ],
    );
  }

  Future<void> _selectDate(BuildContext context, String field) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      final formattedDate =
          '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';

      if (field == 'contractStartdate') {
        controller.contractStartdateController.text = formattedDate;
        controller.updateFormField('contractStartdate', formattedDate);
      } else if (field == 'contractEndDate') {
        controller.contractEndDateController.text = formattedDate;
        controller.updateFormField('contractEndDate', formattedDate);
      }
    }
  }
}
