import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/management/transport_management/controllers/transport_management_controller.dart';

class TransportManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TransportManagementController>(
      () => TransportManagementController(),
    );
  }
}


