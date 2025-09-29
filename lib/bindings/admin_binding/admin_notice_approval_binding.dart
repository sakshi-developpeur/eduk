import 'package:get/get.dart';
import '../../screens/admin/notice_approval/admin_notice_approval_controller.dart';

class AdminNoticeApprovalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminNoticeApprovalController>(() => AdminNoticeApprovalController());
  }
}


