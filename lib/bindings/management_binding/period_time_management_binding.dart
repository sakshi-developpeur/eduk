import 'package:get/get.dart';
import '../../screens/management/period_time_management/controllers/period_time_management_controller.dart';

class PeriodTimeManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PeriodTimeManagementController>(() => PeriodTimeManagementController());
  }
}


