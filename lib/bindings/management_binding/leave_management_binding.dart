import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/management/leave_management/controllers/leave_management_controller.dart';

class LeaveManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LeaveManagementController>(
      () => LeaveManagementController(),
    );
  }
}


