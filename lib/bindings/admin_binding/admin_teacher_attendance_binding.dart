import 'package:get/get.dart';
import '../../screens/admin/teacher_attendance/controllers/admin_teacher_attendance_controller.dart';

class AdminTeacherAttendanceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminTeacherAttendanceController>(
      () => AdminTeacherAttendanceController(),
    );
  }
}

