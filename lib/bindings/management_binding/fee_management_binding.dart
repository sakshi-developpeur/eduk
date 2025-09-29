import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/management/fee_management/controllers/fee_management_controller.dart';

class FeeManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FeeManagementController>(() => FeeManagementController());
  }
}


