import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/teacher_leave/add_teacher_leave/controller/add_teacher_leave_controller.dart';

class SubmitTeacherLeaveBinding extends Bindings {
  @override
  void dependencies() {
    // Assuming SubmitTeacherLeaveService is defined elsewhere
    Get.lazyPut(() => AddTeacherLeaveController());
  }
}
