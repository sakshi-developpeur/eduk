import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/controllers/vendor_controller.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/widgets/vendor_header.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/widgets/vendor_search_filter.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/widgets/vendor_list.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';

class VendorView extends BasePage<VendorController> {
  const VendorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(title: 'Vendor Management'),
      body: Obx(
        () => controller.isLoading
            ? const LoadingWidget()
            : SingleChildScrollView(
                child: Column(
                  children: [
                    // Header with statistics
                    VendorHeader(controller: controller),

                    // Search and filter
                    VendorSearchFilter(controller: controller),

                    // Vendor list
                    VendorList(controller: controller),
                  ],
                ),
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => controller.navigateToAddVendor(),
        backgroundColor: Theme.of(context).primaryColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
