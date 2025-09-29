import 'package:get/get.dart';
import '../../screens/hr_screens/leave_manager/controllers/leave_manager_controller.dart';

class LeaveManagerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LeaveManagerController>(() => LeaveManagerController());
  }
}
