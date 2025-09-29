import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/teacher_attendence/services/teacher_attendance_service.dart';
import 'package:venture_edu_pro/screens/hr_screens/staff/services/staff_service.dart';

import '../../screens/class_teacher_screens/teacher_attendence/controllers/teacher_attendance_controller.dart';

class TeacherAttendanceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StaffService>(() => StaffService());
    Get.lazyPut<TeacherAttendanceService>(() => TeacherAttendanceService());
    Get.lazyPut<TeacherAttendanceController>(
      () => TeacherAttendanceController(),
    );
  }
}
