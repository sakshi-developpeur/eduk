import 'package:get/get.dart';
import '../../screens/dashboard/role_specific/management/management_dashboard_controller.dart';

class ManagementDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ManagementDashboardController>(
      () => ManagementDashboardController(),
    );
  }
}

