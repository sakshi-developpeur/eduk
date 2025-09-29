import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/app_manager/my_text_field.dart';
import 'package:venture_edu_pro/app_manager/common/custom_dropdown.dart';
import '../controllers/add_notice_controller.dart';

class AddNoticeView extends BasePage<AddNoticeController> {
  const AddNoticeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: MyAppbar(
        title: controller.pageTitle,
        action: [
          IconButton(
            onPressed: controller.clearForm,
            icon: Icon(Icons.clear),
            tooltip: 'Clear Form',
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return const Center(child: LoadingWidget());
        }

        return SingleChildScrollView(
          padding: AppPaddings.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Form Card
              Container(
                padding: AppPaddings.all(20),
                decoration: BoxDecoration(
                  color: AppColor.surfaceColor,
                  borderRadius: AppRadius.all(12),
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.shadowColor.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title Field
                    MyTextField(
                      controller: controller.titleController,
                      headerText: 'Notice Title *',
                      hintText: 'Enter notice title',
                      maxLength: 100,
                    ),

                    Spacing.h(20),

                    // Content Field
                    MyTextField(
                      controller: controller.contentController,
                      headerText: 'Notice Content *',
                      hintText: 'Enter notice content',
                      maxLine: 5,
                      minLine: 3,
                      maxLength: 500,
                    ),

                    Spacing.h(20),

                    // Status Field
                    CustomDropdown<String>(
                      label: 'Status',
                      value: controller.formData.value.status.isNotEmpty
                          ? controller.formData.value.status
                          : '',
                      items: controller.statusOptions
                          .map(
                            (status) => DropdownMenuItem(
                              value: status,
                              child: Text(status),
                            ),
                          )
                          .toList(),
                      onChanged: (value) => controller.updateFormField(
                        'status',
                        value ?? 'pending',
                      ),
                    ),

                    Spacing.h(30),

                    // Submit Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: Obx(
                        () => ElevatedButton(
                          onPressed: controller.isFormValid.value
                              ? controller.submitNotice
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.primaryColor,
                            foregroundColor: AppColor.surfaceColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: AppRadius.all(8),
                            ),
                            elevation: 2,
                          ),
                          child: controller.isLoading
                              ? SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColor.surfaceColor,
                                    ),
                                  ),
                                )
                              : Text(
                                  controller.submitButtonText,
                                  style: MyTextTheme.bold(
                                    16,
                                    AppColor.surfaceColor,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Spacing.h(20),

              // Help Text
              Container(
                padding: AppPaddings.all(16),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withValues(alpha: 0.1),
                  borderRadius: AppRadius.all(8),
                  border: Border.all(
                    color: AppColor.primaryColor.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: AppColor.primaryColor,
                      size: 20,
                    ),
                    Spacing.w(12),
                    Expanded(
                      child: Text(
                        'Fields marked with * are required. Make sure to provide clear and informative content for your notice.',
                        style: MyTextTheme.normal(12, AppColor.primaryColor),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
