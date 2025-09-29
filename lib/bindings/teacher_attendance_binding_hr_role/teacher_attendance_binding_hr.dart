import 'package:get/get.dart';
import '../../screens/hr_screens/mark_teacher_attendence/controllers/teacher_attendance_controller.dart';

class HrTeacherAttendanceBinding extends Bindings {
  @override
  void dependencies() {
  
    Get.lazyPut<MarkTeacherAttendanceController>(() => MarkTeacherAttendanceController());
  }
}
