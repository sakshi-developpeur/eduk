import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/screens/dashboard/widgets/management_drawer.dart';
import 'management_dashboard_controller.dart';
import 'management_dashboard_content.dart';

class ManagementDashboardView extends BasePage<ManagementDashboardController> {
  const ManagementDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      key: controller.scaffoldKey,
      drawer: ManagementDrawer(
        onDashboardTap: () {
          Get.back();
          // Already on dashboard, no need to navigate
        },
        onLogoutTap: () {
          Get.back();
          // Handle logout
          UserData().removeUserData();
        },
      ),
      body: SafeArea(
        child: ManagementDashboardContent(controller: controller),
      ),
    );
  }
}
