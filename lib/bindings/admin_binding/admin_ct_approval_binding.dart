import 'package:get/get.dart';
import '../../screens/admin/ct_approval/admin_ct_approval_controller.dart';

class AdminCTApprovalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminCTApprovalController>(() => AdminCTApprovalController());
  }
}

