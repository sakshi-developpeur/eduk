import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/management/timetable_management/controllers/timetable_management_controller.dart';

class TimetableManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TimetableManagementController>(
      () => TimetableManagementController(),
    );
  }
}


