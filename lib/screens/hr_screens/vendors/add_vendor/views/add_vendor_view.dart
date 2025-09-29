import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/add_vendor/controllers/add_vendor_controller.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/add_vendor/widgets/vendor_form.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';

class AddVendorView extends StatelessWidget {
  const AddVendorView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetX<AddVendorController>(
      init: AddVendorController(),
      builder: (controller) {
        return Scaffold(
          appBar: MyAppbar(title: controller.pageTitle),
          body: controller.isLoading
              ? const LoadingWidget()
              : SingleChildScrollView(
                  padding: AppPaddings.all(16),
                  child: VendorForm(controller: controller),
                ),
          bottomSheet: Container(
            padding: AppPaddings.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: controller.clearForm,
                    child: const Text('Clear'),
                  ),
                ),
                Spacing.w(12),
                Expanded(
                  flex: 2,
                  child: Obx(() {
                    print(controller.isFormValid.value);
                    return ElevatedButton(
                      onPressed: controller.isFormValid.value
                          ? controller.submitVendor
                          : null,
                      child: Text(controller.submitButtonText),
                    );
                  }),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
