import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/teacher_leave/controller/teacher_leave_controller.dart';

class TeacherLeaveBinding extends Bindings {
  @override
  void dependencies() {
    // Assuming TeacherLeaveService is defined elsewhere
    Get.lazyPut(() => TeacherLeaveController());
  }
}
