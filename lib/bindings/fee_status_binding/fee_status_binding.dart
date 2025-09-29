import 'package:get/get.dart';
import '../../screens/Student/student_fee_status/controllers/fee_status_controller.dart';
import '../../screens/Student/student_fee_status/services/fee_status_service.dart';

class FeeStatusBinding extends Bindings {
  @override
  void dependencies() {
    // Register the service
    Get.lazyPut<FeeStatusService>(() => FeeStatusService());

    // Register the controller
    Get.lazyPut<FeeStatusController>(() => FeeStatusController());
  }
}
